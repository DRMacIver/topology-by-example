# The moment hull validates the free Boolean completion route

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Root's moment construction gives a positive Polishable Fin-free nonsplittable hull. This note independently checks that construction and relates it to the original Graev-completion proposal. These are informal arguments, not Lean declarations and not a Boolean cut realization or a topological counterexample to the main conjecture. P2 independently checked sections 2–3, including uniform dependence on basis prefixes and the target-ultrametric Graev extension; that audit passed.

## 1. The moment Polish group

Let V be the vector space of finitely supported F_2-sequences on N, put V_n=span(e_0,...,e_(n-1)), and set I=V minus {0}. For each k let T_k be the countable discrete Boolean group of finitely supported functions on the finite subsets S of N with cardinality at most k. Define

    m_(k,n)(f)(S) = sum_(x in V_n) f(x) product_(i in S) x_i.

Only S subset {0,...,n-1} can give a nonzero coordinate, so m_(k,n)(f) lies in T_k. The map m_(k,n):2^V->T_k is a continuous homomorphism, since it depends on the finite set of coordinates V_n and has finite image.

Write FinSeq(T_k) for the countable group of eventually zero T_k-valued sequences, with its DISCRETE topology. Define G_full to consist of those f for which (m_(k,n)(f))_n is eventually zero for every k. The graph of f together with all its moment sequences is a closed subgroup of

    2^V times product_k FinSeq(T_k).

Closedness follows from the equations at each fixed (k,n), comparing two continuous maps into the discrete T_k. The ambient product is Polish, so the graph is a Polish group, and projection injects it continuously into 2^V. This supplies G_full with a Polish group topology.

Every infinite-dimensional subspace indicator 1_L lies in G_full. Once dim(L intersect V_n)>k, the sum of every polynomial of degree at most k over L intersect V_n vanishes: after a linear parametrization by F_2^d, every monomial has degree less than d and misses some variable, so its full sum is zero. This works for all monomials S simultaneously. Thus G_full contains H_full.

Conversely a nonzero finitely supported f cannot belong to G_full. Put its support inside V_N and choose a support point v. The degree-N polynomial

    product_(i<N, v_i=1) x_i times product_(i<N, v_i=0) (1+x_i)

is the delta function of v on V_N. Its pairing with f is one, so some monomial of degree at most N has nonzero pairing with f. That moment remains nonzero at every stage n>=N. This includes N=0 and support {0}.

Restriction to I is therefore injective on G_full and its image G remains Fin-free. The inherited Polish group topology has continuous inclusion into 2^I. It has the same Borel structure as the relative one: for each k, the preimage of any specified entire moment sequence is closed in 2^V, and the coordinate group FinSeq(T_k) is countable; alternatively the continuous injective Polish projection gives the same conclusion. Omitting the zero coordinate also preserves the Borel structure by injectivity. Since H subset G, the earlier Hindman argument makes G nonsplittable.

## 2. Canonical increasing basis coordinates

Every infinite-dimensional L subset V has a unique increasing reduced basis b_0,b_1,... obtained by selecting the least binary-coded vector of L outside the span of the preceding choices. Its maximal nonzero coordinate, called its pivot, strictly increases. Each basis vector is reduced against the earlier pivots. Conversely every infinite sequence satisfying these finite conditions gives such a subspace. The space P of these sequences is a closed subspace of the product of the countable discrete vector space V, with its usual complete prefix ultrametric.

For every n, L intersect V_n is the span of exactly those b_j whose pivot is less than n. Higher-pivot vectors cannot cancel their greatest pivot in a nontrivial finite combination. Consequently agreement of the first k+1 basis vectors determines the ENTIRE degree-at-most-k moment sequence of 1_L. Before the pivot of b_k has entered V_n, the intersection L intersect V_n is determined by that prefix. After it has entered, the intersection has dimension at least k+1 and all those moments are zero.

Membership of any fixed v in L is likewise determined by a uniform finite number of initial basis vectors, for example any prefix longer than the dimension of the finite coordinate space containing v. Thus

    P -> G_full,     L -> 1_L,

is uniformly continuous when G_full is given a compatible complete translation-invariant product ultrametric using its f-coordinates and its discrete moment-sequence coordinates. For each finite collection of target coordinates one common finite prefix suffices. No uniform bound on the VALUES of the pivots is needed.

In particular the map is continuous for the usual Grassmannian topology as well. Given L and k, choose N with dim(L intersect V_N)>k. Agreement of L' with L on the finite V_N fixes all early moments and makes every later degree-at-most-k moment zero for both subspaces.

## 3. Extension from the metric free Boolean group

Adjoin a base point * to P at distance one, taking the bounded complete prefix metric on P. The free Boolean group consists of finite subsets of P, with symmetric difference. Give it the Graev matching norm: pair its generators, using the base point for odd parity, and minimize the sum of the paired distances. There are only finitely many pairings for any fixed word, so this is a genuine invariant metric. Its completion B is a separable complete metric Boolean group; finite words from a countable dense subset of P are dense.

The generator map L -> 1_L induces a homomorphism on finite words into G_full. This homomorphism is uniformly continuous. Given epsilon, choose delta<1 such that delta-close generator parameters have images epsilon-close in the target ultrametric. A word of Graev norm less than delta has a pairing of total cost less than delta. No generator can be paired to the base point, since that would cost one. Every paired generator difference is epsilon-small in G_full, and the ultrametric inequality bounds their finite sum by their maximum, also less than epsilon.

Completeness of G_full extends the homomorphism to B. Hence every coordinatewise image of a Graev-Cauchy word sequence belongs to G_full, and no such sequence can produce a nonzero finitely supported function. The kernel of the extended map is closed. Its Polish quotient gives a Polishable image subgroup containing H_full and still avoiding every nonzero finite support; restricting to I gives the analogous statement for H.

The extension image need not equal all of G_full, and no surjectivity claim is needed. Both the explicit moment group and this completion image defeat the broad assertion that every Polishable Fin-free subgroup of 2^I is splittable. Neither construction yet supplies the Boolean endpoint potentials required for a Polish connected-space construction.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
