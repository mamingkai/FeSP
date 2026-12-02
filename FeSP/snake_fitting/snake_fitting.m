function snake_fitting

%% instructions (LP: 17-05-2025)
% - choose dataset (by setting if 0 to if 1)
% - choose which signal you want to process (comment two of the 'signal' lines, leave one)
% - specify the snake_half_length for the first and second smoothing step
% - specify the maximum polynomial order for the first and second smoothing
% step
% - specify whether you want to view the progress of fitting (below the "if
% 0" chunks)

%% Notes: 
% The currently settings have been optimized by LP, but one may want to
% explore other parameter values to see whether the results can be
% improved. 
% The output contains the smoothed values of y (where y is either S, P or
% Fe2), the time derivatives (dy/dt), and also the time-integrated values
% (cummulative sum) of the time derivatives (y2). The latter should be,
% theoreticall, the same as the smoothed values, but they are only
% approximately the same. The output is also exported graphically to
% immediately see the results.

%% define input folder, file and "fitting snake" parameters

fldname = './input/'; % raw effluent data (outputs are written next to the input file)
    
if 1
    csvname = 'pH7373R1_updated.csv';
    % uncomment one of the signals:
    signal = 'S'; snake_half_length = [9 6]; max_n = [5 3];
    %signal = 'Fe2'; snake_half_length = [5 3]; max_n = [5 4];
    %signal = 'P'; snake_half_length = [6 5]; max_n = [4 3];
end

if 0
    csvname = 'pH7373R2_updated.csv';
    signal = 'S'; snake_half_length = [9 6]; max_n = [5 3];
    signal = 'Fe2'; snake_half_length = [5 3]; max_n = [5 4];
    signal = 'P'; snake_half_length = [6 5]; max_n = [4 3];
end

if 0
    csvname = 'pH7373R3_updated.csv';
    signal = 'S'; snake_half_length = [7 6]; max_n = [4 4];
    signal = 'Fe2'; snake_half_length = [4 3]; max_n = [5 3];
    signal = 'P'; snake_half_length = [6 5]; max_n = [4 3];
end

if 0
    csvname = 'pH7373R4_updated.csv';
    signal = 'S'; snake_half_length = [11 6]; max_n = [5 3];
    signal = 'Fe2'; snake_half_length = [5 4]; max_n = [5 4];
    signal = 'P'; snake_half_length = [6 5]; max_n = [4 3];
end

if 0
    csvname = 'pH7373R5_updated.csv';
    signal = 'S'; snake_half_length = [9 6]; max_n = [5 4];
    signal = 'Fe2'; snake_half_length = [4 3]; max_n = [4 3];
    signal = 'P'; snake_half_length = [6 5]; max_n = [4 3];
end

if 0
    csvname = 'pH7383R1_updated.csv';
    signal = 'S'; snake_half_length = [10 6]; max_n = [5 3];
    signal = 'Fe2'; snake_half_length = [7 4]; max_n = [4 3];
    signal = 'P'; snake_half_length = [7 4]; max_n = [4 3];
end

if 0
    csvname = 'pH7383R2_updated.csv';
    signal = 'S'; snake_half_length = [12 6]; max_n = [4 3];
    signal = 'Fe2'; snake_half_length = [7 4]; max_n = [4 3];
    signal = 'P'; snake_half_length = [7 4]; max_n = [4 3];
end

if 0
    csvname = 'pH7383R3_updated.csv';
    signal = 'S'; snake_half_length = [8 5]; max_n = [4 2];
    signal = 'Fe2'; snake_half_length = [7 3]; max_n = [4 3];
    signal = 'P'; snake_half_length = [8 5]; max_n = [4 3]; % [8 5] = setting used for the paper (Table S3); was [7 3]
end

if 0
    csvname = 'pH7383R4_updated.csv';
    signal = 'S'; snake_half_length = [9 6]; max_n = [5 3];
    signal = 'Fe2'; snake_half_length = [4 3]; max_n = [3 4];
    signal = 'P'; snake_half_length = [10 4]; max_n = [5 3];
end

if 0
    csvname = 'pH7383R5_updated.csv';
    signal = 'S'; snake_half_length = [6 4]; max_n = [5 3];
    signal = 'Fe2'; snake_half_length = [4 3]; max_n = [3 2];
    signal = 'P'; snake_half_length = [10 4]; max_n = [5 3];
end

if 0
    csvname = 'pH8373R1_updated.csv';
    signal = 'S'; snake_half_length = [7 3]; max_n = [5 4];
    signal = 'Fe2'; snake_half_length = [4 3]; max_n = [3 2];
    signal = 'P'; snake_half_length = [10 4]; max_n = [5 3];
end

if 0
    csvname = 'pH8373R2_updated.csv';
    signal = 'S'; snake_half_length = [7 7]; max_n = [3 3];
    signal = 'Fe2'; snake_half_length = [9 5]; max_n = [4 2];
    signal = 'P'; snake_half_length = [10 4]; max_n = [5 3];
end

if 0
    csvname = 'pH8373R3_updated.csv';
    signal = 'S'; snake_half_length = [7 7]; max_n = [3 3];
    signal = 'Fe2'; snake_half_length = [9 5]; max_n = [4 2];
    signal = 'P'; snake_half_length = [10 4]; max_n = [5 3];
end

if 0
    csvname = 'pH8373R4_updated.csv';
    signal = 'S'; snake_half_length = [7 8]; max_n = [5 3];
    signal = 'Fe2'; snake_half_length = [9 5]; max_n = [4 2];
    signal = 'P'; snake_half_length = [12 5]; max_n = [5 4];
end

if 0
    csvname = 'pH8373R5_updated.csv';
    signal = 'S'; snake_half_length = [11 9]; max_n = [4 4];
    signal = 'Fe2'; snake_half_length = [9 5]; max_n = [4 2];
    signal = 'P'; snake_half_length = [13 9]; max_n = [2 2];
end

if 0
    csvname = 'pH8383R1_updated.csv';
    signal = 'S'; snake_half_length = [11 9]; max_n = [4 4];
    signal = 'Fe2'; snake_half_length = [9 5]; max_n = [4 2];
    signal = 'P'; snake_half_length = [13 9]; max_n = [2 2];
end

if 0
    csvname = 'pH8383R2_updated.csv';
    signal = 'S'; snake_half_length = [11 8]; max_n = [2 3];
    signal = 'Fe2'; snake_half_length = [9 4]; max_n = [4 3];
    signal = 'P'; snake_half_length = [13 9]; max_n = [2 2];
end

if 0
    csvname = 'pH8383R3_updated.csv';
    signal = 'S'; snake_half_length = [11 8]; max_n = [2 3];
    signal = 'Fe2'; snake_half_length = [9 4]; max_n = [4 3];
    signal = 'P'; snake_half_length = [13 9]; max_n = [2 2];
end

if 0
    csvname = 'pH8383R4_updated.csv';
    signal = 'S'; snake_half_length = [5 8]; max_n = [3 3];
    signal = 'Fe2'; snake_half_length = [9 5]; max_n = [4 2];
    signal = 'P'; snake_half_length = [8 8]; max_n = [5 4];
end

if 0
    csvname = 'pH8383R5_updated.csv';
    signal = 'S'; snake_half_length = [14 5]; max_n = [3 3];
    signal = 'Fe2'; snake_half_length = [9 5]; max_n = [4 3];
    signal = 'P'; snake_half_length = [12 10]; max_n = [4 4];
end

%% define other parameters

p_threshold = 0.05;
display_graphs = 1; % display the snake
pause_after_each_fit = 0.02; % choose 2 or more for manual progress

%% the processing starts here

% load data
infile = [fldname csvname];
d = readtable(infile);

% extract the correct columns and non-empty values
dsel = table2array( d(:,{'time', signal}) );
dsel = dsel(~isnan(dsel(:,2)), :);

% smooth data first
[x, y, xs, ys, dydxs, n_optimal] = smooth_derivative(dsel, snake_half_length(1), max_n(1), p_threshold, display_graphs, pause_after_each_fit);

% find smoothed data and its 1st derivative
dsel1 = [xs ys];
[~, ~, xs1, ys1, dydxs1, n_optimal1] = smooth_derivative(dsel1, snake_half_length(2), max_n(2), p_threshold, display_graphs, pause_after_each_fit);

% for the final output, interpolate the dy/dx data to time points every 0.5 min
dx = 0.5;
x_fin = [0:dx:max(x)]';
y_fin = interp1(xs1, ys1, x_fin, 'linear', ys1(1));
dy_fin = interp1(xs1, dydxs1, x_fin, 'linear', dydxs1(1));
% include also the cummulative sum derived from the interpolated
% derivatives
y_fin2 = cumsum(dy_fin)*dx + y_fin(1);

% save output
%out = [x y xs ys dydxs n_optimal xs1 ys1 dydxs1 n_optimal1];
out = [x_fin y_fin y_fin2 dy_fin];
tout=array2table(out,'VariableNames',{'t',[signal '1'],[signal '2'],['d' signal '2.dt']});
[a,b,c] = fileparts(infile);
outfile = sprintf('%s%s%s_%s_%d_%d%s',a, filesep, b, signal, snake_half_length, c);
writetable(tout, outfile);
fprintf(1, 'Output exported to %s\n', outfile);

% plot results
f2 = figure(2);
subplot(2,2,1);
hold off;
plot(x, y, 'ko', 'MarkerSize', 8, 'MarkerFaceColor','#bbbbbb');
hold on
plot(xs, ys, 'go-', 'MarkerSize', 4, 'LineWidth', 1);
plot(xs1, ys1, 'ro-', 'MarkerSize', 6, 'LineWidth', 1);
plot(x_fin, y_fin, 'b--', 'LineWidth', 2);
plot(x_fin, y_fin2, 'm--', 'LineWidth', 2);
xlabel('x');
ylabel(signal);
title('original, smoothed, cumsum data');
subplot(2,2,2);
hold off;
plot(xs, dydxs, 'go-', 'MarkerSize', 4, 'LineWidth', 1);
hold on;
plot(xs1, dydxs1, 'ro-', 'MarkerSize', 6, 'LineWidth', 1);
plot(x_fin, dy_fin, 'b--', 'LineWidth', 2);
xlabel('x');
ylabel(['d' signal '/dx']);
title('1st derivative');
subplot(2,1,2);
hold off;
plot(xs, n_optimal, 'go-', 'MarkerSize', 4, 'LineWidth', 2);
hold on;
plot(xs1, n_optimal1, 'ro-', 'MarkerSize', 6, 'LineWidth', 2);
xlabel('x');
ylabel('N_{optim}');
title('order of optimal polynomial');

% export figure
outfile = sprintf('%s%s%s_%s_%d_%d%s',a, filesep, b, signal, snake_half_length, '.png');
f2.Units='normalized';
f2.OuterPosition=[0 0 1 1];
print(f2, outfile, '-dpng', '-r150');
fprintf(1, 'Output exported to %s\n', outfile);

a=0;

end

function [x, y, xs, ys, dydxs, n_optimal] = smooth_derivative(dsel, snake_half_length, max_n, p_threshold, display_graphs, pause_after_each_fit)

% extract x and y to be fitted by different models
x = dsel(:,1);
y = dsel(:,2);
N = length(x);

% initialize output to zeros
xs = zeros(N,1);
ys = xs;
dydxs = xs;
n_optimal = xs;

for central_point = 1:N

    % calculate indices of the data points to be fitted based on the central
    % point and the snake's half length
    ind = [-snake_half_length : snake_half_length] + central_point;
    
    % approach 1: at the edges, substitute points that go beyond the
    % boundaries by points that expand the snake:
    if 0
        ind0 = ind(ind<1);
        indN = ind(ind>N);
        if ~isempty(ind0)>0
            xind_offset = length(ind0);
        elseif ~isempty(indN)>0
            xind_offset = -length(indN);
        else
            xind_offset = 0;
        end
        ind = ind + xind_offset;
    end
    
    % approach 2: at the edges, cut off points that go beyond the
    % boundaries
    if 1
        xind_offset = length(find(ind<1));
        %l1 = length(ind);
        ind = ind(ind>=1 & ind<=N);
        %l2 = length(ind);        
    end

    % select x and y values to be fitted
    xsel = x(ind); ysel = y(ind);

    % fit with multiple models (for now only polynomials are used
    [p0, ~, mu0] = polyfit(xsel, ysel, 0);
    [p1, ~, mu1] = polyfit(xsel, ysel, 1);
    [p2, ~, mu2] = polyfit(xsel, ysel, 2);
    [p3, ~, mu3] = polyfit(xsel, ysel, 3);
    [p4, ~, mu4] = polyfit(xsel, ysel, 4);
    [p5, ~, mu5] = polyfit(xsel, ysel, 5);
    %ft = fittype('a*exp(-b*x) + c','indep','x');
    %m6 = fit(xsel, ysel, ft, 'start',[-2*std(ysel), 1/std(xsel), mean(ysel)]); 

    % calculate smoothed model predictions (y) and 1st derivatives (dy/dx) for each polynomial
    [y0, dydx0] = model_predictions(xsel, mu0, p0);
    [y1, dydx1] = model_predictions(xsel, mu1, p1);
    [y2, dydx2] = model_predictions(xsel, mu2, p2);
    [y3, dydx3] = model_predictions(xsel, mu3, p3);
    [y4, dydx4] = model_predictions(xsel, mu4, p4);
    [y5, dydx5] = model_predictions(xsel, mu5, p5);
    %x0 = xsel; 
    %y6 = m6(x0);

    % assemble model predictions, 1st derivatives and lengths of model parameters
    ypred = [ysel y0];
    dydxpred = [dydx0];
    np = [length(xsel) length(p0)];
    
    if max_n>0
        ypred = [ypred y1];
        dydxpred = [dydxpred dydx1];
        np = [np length(p1)];
    end
    
    if max_n>1
        ypred = [ypred y2];
        dydxpred = [dydxpred dydx2];
        np = [np length(p2)];
    end
    
    if max_n>2
        ypred = [ypred y3];
        dydxpred = [dydxpred dydx3];
        np = [np length(p3)];
    end
    
    if max_n>3
        ypred = [ypred y4];
        dydxpred = [dydxpred dydx4];
        np = [np length(p4)];
    end
    
    if max_n>4
        ypred = [ypred y5];
        dydxpred = [dydxpred dydx5];
        np = [np length(p5)];
    end
        
    % find the optimal model: it yields significantly lower SSR than the
    % model with a lower number of parameters
    [pvals, ssr, ~] = find_signif_model(ypred, np);
    p_optimal = find([0 pvals]<p_threshold, 1, 'last');    
    %pvals
    %ssr
    %n_optimal
    
    % this is the final output: optimal fitting model and value and 1st
    % derivative derived from the optimal fiting model:
    n_optimal(central_point) = p_optimal - 1;
    xs(central_point) = xsel(snake_half_length+1 - xind_offset);
    ys(central_point) = ypred(snake_half_length+1 - xind_offset, n_optimal(central_point)+2);
    dydxs(central_point) = dydxpred(snake_half_length+1 - xind_offset, n_optimal(central_point)+1);

    % display results graphically (for debugging)
    if display_graphs
           
        f1=figure(1);
        subplot(2,1,1);
        hold off
        
        % add all data
        plot(x, y, 'ko', 'MarkerSize', 6, 'MarkerFaceColor','#bbbbbb');

        % mark selected (fitted) data points        
        hold on
        plot(xsel, ysel, 'ko', 'MarkerSize', 8, 'MarkerFaceColor','#888888');

        % add model predictions
        plot(xsel, y0, 'r-', 'linewidth', 3);
        plot(xsel, y1, 'g-', 'linewidth', 3);
        plot(xsel, y2, 'b-', 'linewidth', 3);
        plot(xsel, y3, 'm-', 'linewidth', 3);
        plot(xsel, y4, '--', 'color', '#00cccc', 'linewidth', 3);
        plot(xsel, y5, '--', 'color', '#cccc00', 'linewidth', 3);
        %plot(x0, y6, 'k--', 'linewidth', 3);
        
        % add central point
        plot(x(central_point), y(central_point), 'ks', 'MarkerSize', 11, 'LineWidth', 2);
        % and its smoothed version
        plot(xs(central_point), ys(central_point), 'ks', 'MarkerSize', 17, 'LineWidth', 2);
        title(sprintf('N_{optim} = %d', n_optimal(central_point)));
        
        % plot 1st derivatives
        subplot(2,1,2);
        hold off;
        plot(xsel, dydx0, 'r-', 'linewidth', 3);
        hold on;
        plot(xsel, dydx1, 'g-', 'linewidth', 3);
        plot(xsel, dydx2, 'b-', 'linewidth', 3);
        plot(xsel, dydx3, 'm-', 'linewidth', 3);
        plot(xsel, dydx4, '--', 'color', '#00cccc', 'linewidth', 3);
        plot(xsel, dydx5, '--', 'color', '#cccc00', 'linewidth', 3);
        
        % add prediction
        plot(xs(central_point), dydxs(central_point), 'ks', 'MarkerSize', 17, 'LineWidth', 2);
        title(sprintf('N_{optim} = %d', n_optimal(central_point)));

        % make a pause
        if pause_after_each_fit>=2
            input(sprintf('i=%d/%d done. Press enter to continue.', central_point, N));
        else
            fprintf(1, 'i=%d/%d done.\n', central_point, N);
            pause(pause_after_each_fit);
        end
    end

end
end

function [y, dydx] = model_predictions(xsel, mu, p)
    xp = (xsel-mu(1))/mu(2); 
    dx = mu(2);
    y = polyval(p, xp);
    switch length(p)
        case 2, dydx = p(1)/dx * ones(size(xp));
        case 3, dydx = ( 2*p(1)*xp + p(2) )/dx;
        case 4, dydx = ( 3*p(1)*xp.^2 + 2*p(2)*xp + p(3) )/dx;
        case 5, dydx = ( 4*p(1)*xp.^3 + 3*p(2)*xp.^2 + 2*p(3)*xp + p(4) )/dx;
        case 6, dydx = ( 5*p(1)*xp.^4 + 4*p(2)*xp.^3 + 3*p(3)*xp.^2 + 2*p(4)*xp + p(5) )/dx;            
        otherwise, dydx = 0*ones(size(xp));
    end
end

function [p_values, ssr, df] = find_signif_model(y, np)
    Lnp = length(np);
    ssr = zeros(1, Lnp-1); df  = ssr;
    for i=2:Lnp
        % sum of squared residuals
        ssr(i-1) = sum( (y(:,i) - y(:,1)).^2 );
        % degrees of freedom
        df(i-1) = np(1) - np(i);
    end
    %p_values = nan(Lnp-1, Lnp-1);
    %for i=1:(Lnp-1)
    %    for j=1:(Lnp-1)
    %        if ssr(j)<ssr(i)
    %            p_values(i,j) = compare_models(ssr, df, i, j);
    %        end
    %    end
    %end
    
    p_values = nan(1, Lnp-2);
    for i=1:(Lnp-2)
        if ssr(i+1)<ssr(i)
            p_values(i) = compare_models(ssr, df, i, i+1);
        end
    end
    
end

function pval = compare_models(ssr, df, i, j)
% compare model j to model i
    
    % calculate the F value    
    ssr_factor = ssr(i) - ssr(j);
    df_factor  = df(i)  - df(j);
    ms_factor = ssr_factor/df_factor;
    ms_j = ssr(j)/df(j);
    Fval = ms_factor/ms_j;
    
    % significance of how much better model_j is compared to model_i
    pval = 1 - fcdf(Fval, abs(df_factor), df(j));
    
end