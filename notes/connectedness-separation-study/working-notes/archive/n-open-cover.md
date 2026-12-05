# Two open connected pieces with a totally disconnected overlap

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

This direct parcel concerns a hypothetical Polish biconnected space

    X = U union V,

where U,V are open connected spaces without dispersion points, W=U intersect V is totally disconnected, and D_0=X minus V and D_1=X minus U are closed countable sets. Thus U=W union D_0 and V=W union D_1. Both cores and W are nonempty. No impossibility proof is obtained below.

## 1. Every nonempty clopen part of the overlap crosses every intermediate level

Let

    h(x)=dist(x,D_0)/(dist(x,D_0)+dist(x,D_1)).

The denominator is positive, since the disjoint sets D_0,D_1 are closed. The function is continuous, has zero set D_0, has one set D_1, and takes values strictly between zero and one on W.

If H is any nonempty clopen subset of W, define u on U by h on H and zero elsewhere. It is continuous on W; at every point of D_0, the inequality 0<=u<=h proves continuity. Thus u(U)={0} union h(H) is an interval. Similarly define v on V by h on H and one elsewhere. Continuity at D_1 follows from 0<=1-v<=1-h, so v(V)={1} union h(H) is an interval. These two assertions force

    h(H)=(0,1).

In particular every intermediate level of h is a closed clopen transversal of W. This does not show that a level is countable or compact.

## 2. An explicit nonliftable circle map

Choose a nonempty proper clopen H of W; it exists because W is a nontrivial totally disconnected space. Define g:X to the unit circle by

    g(x)=exp(2*pi*i*h(x)) for x in H,
    g(x)=1 otherwise.

This is continuous. On U it is the exponential of the continuous real function u from §1. On V it is the exponential of v-1. These local lifts differ on W by the characteristic function of H.

There is no global continuous real lift ell with exp(2*pi*i*ell)=g. If there were, ell-u would be a continuous integer-valued function on connected U, hence constant. Likewise ell-(v-1) would be constant on connected V. Their difference would force the characteristic function of H to be constant on W, a contradiction.

This is the elementary form of the relevant Mayer--Vietoris obstruction. It is a structural consequence, not yet a contradiction to biconnectedness without a dispersion point. Singular H_0 would track path components, which is not an appropriate replacement for connected components here. Total disconnectedness likewise does not make all quasicomponents singletons.

Biconnectedness alone does not force all circle maps to lift. Take a nontrivial Polish dispersion-point space C with apex p and another point q, and glue two copies identically at p and q. Finite closed metric gluing preserves Polishness. The puncture at p is covered by two closed totally disconnected copies intersecting at q, so the finite-interface theorem makes it totally disconnected; the double is connected and biconnected with dispersion point p. Choose a continuous t:C to [0,1] with t(p)=0 and t(q)=1. Map one copy by exp(pi*i*t) and the other by exp(-pi*i*t). The maps agree at the two gluing points. A global real lift would differ by integer constants from t/2 and -t/2 on the two connected copies. Agreement at p forces equal constants, while agreement at q contradicts that equality. This example has a dispersion point and its two copies are closed; it does not refute the actual no-DP open-cover target.

## 3. Countably infinite boundary traces on both cores

For a nonempty proper clopen H of W, put

    B_i = closure_X(H) intersect D_i.

These sets are closed and countable in X. In U the boundary of H is exactly B_0, since H is closed in W. The two nonempty open sets H and U minus closure_X(H) partition U minus B_0; the second contains W minus H. Thus B_0 is a closed separator of U. It is infinite because U has no dispersion point and remains connected after every finite deletion. The same argument makes B_1 an infinite closed separator of V.

Consequently every nonconstant binary continuous function on W has a genuinely infinite boundary trace at each core. This does not prove these traces have the Baire property, a countable coinitial subfamily, or a simultaneous splitting. The family of full clopen functions on a Polish overlap can require a coanalytic extension condition, so merely recoding the two boundaries does not remove the established regularity gap.

The open-cover hypothesis is stronger than the earlier closed-copy Tzannes double, and that example is not used as a counterexample here. The outstanding step is an actual obstruction to this open Polish configuration, or a construction of disjoint connected subsets from it. Neither has been established in this parcel.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
