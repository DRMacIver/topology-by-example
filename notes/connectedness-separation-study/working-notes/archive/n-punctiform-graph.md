# A connected Polish punctiform graph over the real line

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Status: direct construction, independently checked by root and P3; both audits passed. It disproves the proposed auxiliary assertion that a connected punctiform Polish space cannot map continuously countable-to-one onto a nondegenerate real interval. The projection in this example is a bijection. It does not refute the main impossibility target: every point of this graph is a cut point. No literature search or Lean claim is made.

## 1. The function and its exact discontinuity set

Enumerate the rational numbers without repetition as (q_j), and fix positive real numbers a_j with finite sum, for example a_j=2^(-j-1). Define

    s_j(x) = sin(1/(x-q_j))     when x != q_j,
    s_j(q_j) = 0,
    g(x) = sum_j a_j s_j(x).

The series converges uniformly, because |a_j s_j(x)|<=a_j for every x. It therefore defines a bounded real function on all of R.

At an irrational x, every summand is continuous at x, so uniform convergence makes g continuous there. At a rational q_j, write

    g = a_j s_j + h_j,     h_j = sum_(i != j) a_i s_i.

Every summand of h_j is continuous at q_j, and its series is uniformly convergent. Hence h_j is continuous at q_j. The first term oscillates between -a_j and a_j on both sides, while its value at q_j is zero. Thus g is discontinuous at q_j. Its discontinuity set is exactly Q.

There is also a bilateral approach to the chosen graph point. The sequences

    x_m^+ = q_j + 1/(m*pi),
    x_m^- = q_j - 1/(m*pi)

have s_j(x_m^+)=s_j(x_m^-)=0. Therefore

    (x_m^+,g(x_m^+)) -> (q_j,g(q_j)),
    (x_m^-,g(x_m^-)) -> (q_j,g(q_j)).

Coincidence of some x_m with other rational q_i causes no problem: h_j is continuous at q_j as a function defined on ALL real points. At irrational x the same bilateral graph approach follows from continuity.

## 2. The graph is Polish

Put G={(x,g(x)):x in R}, with its subspace topology in R^2, and let C be its closure. At an irrational coordinate x, the vertical fiber of C is the singleton {(x,g(x))}, by continuity of g at x.

At q_j, continuity of h_j and the full cluster interval [-1,1] of s_j show that the fiber of C is exactly

    {q_j} times [g(q_j)-a_j, g(q_j)+a_j].

Consequently

    C minus G = union_j {q_j} times
        ([g(q_j)-a_j,g(q_j)+a_j] minus {g(q_j)}).

Each displayed punctured vertical interval is F_sigma in R^2: remove an open interval of radius 1/m about its midpoint and take the union over m of the resulting compact segments. Hence C minus G is F_sigma. Since C is closed, G is G_delta in R^2. Thus G is separable and completely metrizable.

The first-coordinate projection pi:G->R is continuous and bijective.

## 3. A graph-connectedness lemma

Let f:R->R be continuous except at a countable set Q_0. Assume that at every x, the point (x,f(x)) is a limit of graph points with coordinates approaching x from the left, and also from the right. Then the graph of f is connected.

Suppose instead that a continuous binary function on the graph takes both values. Pull it back along x -> (x,f(x)) to a coloring c:R->{0,1}. At every continuity point of f, c is locally constant. Put

    A=c^-1{0},     B=c^-1{1},
    M=closure_R(A) intersect closure_R(B).

The mixed boundary M is closed, is contained in Q_0, and is nonempty. For the last assertion, if the two closures were disjoint, they would form a nontrivial closed partition of the connected real line. Thus M is a nonempty countable closed subset of R.

Such a set has an isolated point x: otherwise its countably many singleton subsets would all be nowhere dense, contrary to the Baire theorem in the complete space M. Choose an interval around x containing no other point of M. On each of its two punctured sides c is locally constant, because those points lie outside M; connectedness of each side makes c constant there. At least one side has a color different from c(x), or x would not belong to M.

The assumed graph approach from that side gives points of the opposite color converging to (x,f(x)). This contradicts continuity of the binary function on the graph. Therefore the graph is connected.

The function g in section 1 satisfies this lemma, so G is connected. The same proof applies to its restriction over any nonempty open real interval.

## 4. The graph is punctiform

Suppose K is a nondegenerate compact connected subset of G. Its projection is a compact connected subset of R. Since pi is injective, that projection is a nondegenerate interval [u,v], with u<v, and

    pi restricted to K : K -> [u,v]

is a continuous bijection from a compact space to a Hausdorff space. It is therefore a homeomorphism. Its inverse is x -> (x,g(x)), so g restricted to [u,v] is continuous.

But (u,v) contains a rational q_j, and the oscillatory sequences establishing discontinuity at q_j can be taken entirely inside (u,v). This is a contradiction. Every compact connected subset of G is therefore a singleton: G is punctiform.

## 5. Exact consequence and limitation

We have a nontrivial connected punctiform Polish space with a continuous BIJECTION onto R. Restricting to a nonempty open interval gives the corresponding example over that interval.

Every graph point is nevertheless a cut point. Removing (t,g(t)) leaves the two nonempty disjoint relatively open subsets with first coordinates less than t and greater than t. The graph also visibly has disjoint nondegenerate connected subsets, for example its restrictions over two disjoint open intervals.

Thus Polishness, punctiformity and countable fibers alone cannot justify the proposed compact-continuum extraction. A further use of the no-finite-separator hypothesis would be essential. This example is not biconnected and has no bearing against the stronger universal impossibility statement which retains that hypothesis.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
