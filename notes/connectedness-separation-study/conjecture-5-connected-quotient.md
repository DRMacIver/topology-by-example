# A connected Hausdorff quotient with a closed discrete matching

The [double-fan theorem](../../lean/TopologyByExample/Theorems/ConnectedCuts/DoubleFan.lean)
proves the quotient and parity conclusions using an explicit Baire-space variant. The source is zero-dimensional
Polish, and its quotient is nontrivial, Hausdorff and connected. Every fiber
has size at most two, only countably many fibers are nontrivial, and the full
ordered off-diagonal pair relation is closed discrete in the source square.

This does not establish a biconnected Polish counterexample. The elementary matching constraints in this construction split into two independently sufficient subfamilies by parity of one sequence index.

The quotient is not metrizable: every continuous real-valued function on it
is constant. The [separable cut analysis](conjecture-5-separable-cut-algebras.md)
records the remaining obstruction to an unsplittable construction.

## 1. The double-fan operation

At a finite stage let W be a countable complete ultrametric space, a topological sum of countably many components, each of diameter at most one, with distance two between different components. Let p and q be two different points of W. They need not be isolated and need not be in different components.

Attach an ultrametric fan at p. Its new points are a^p_(n,m), for positive integers n,m, with

    d(p,a^p_(n,m)) = 2^(-n).

For different fan points their distance is the maximum of their displayed radii. For x in the old component of p, set

    d(x,a^p_(n,m)) = max(d(x,p), 2^(-n)).

Attach a second such fan at q. The same ultrametric wedge rule supplies distances between the two fans. In particular, when p and q are in the same component, the distance between a point in one new fan and a point in the other is the maximum of the two radii and d(p,q). Old distances are unchanged.

For each positive integer n create an entirely fresh component B_n. Its points are r_n and b^p_(n,m), b^q_(n,m), for positive integers m. Put

    d(r_n,b^p_(n,m)) = d(r_n,b^q_(n,m)) = 2^(-m),

and give different nonroot points distance equal to the maximum of their radii. Thus both sequences converge to r_n. Every new B_n is at distance two from every other component. The new space W' is complete, countable and zero-dimensional. The old W is a closed isometric subspace.

For completeness of the wedge construction: a Cauchy sequence which eventually stays in one constituent complete space converges there. If it switches between old and new portions arbitrarily late, its distances to the common attaching point tend to zero, so it converges to that point. The same argument handles the two fan wedges. A Cauchy sequence in the separated sum eventually lies in one component.

Add the disjoint identifications

    a^p_(n,m) ~ b^p_(n,m),
    a^q_(n,m) ~ b^q_(n,m).

All four endpoint families are fresh. No old point is identified with anything new. Later operations may attach fans at these endpoints but never change these equivalence classes. Accordingly every nontrivial fiber throughout the construction has exactly two points.

## 2. The gadget forces the two apex values to agree

Let f be a continuous map from any later source space, or its completion, to {0,1}, and suppose f is equal at every matched pair of this gadget. The old distances and all displayed convergences persist under later operations and completion.

Continuity at p and q gives N such that for all n>=N and every m,

    f(a^p_(n,m))=f(p),    f(a^q_(n,m))=f(q).

The matching transfers these equalities to the two sequences in B_n. Taking their common limit r_n gives f(p)=f(r_n)=f(q). This remains true if finitely many matching constraints in the whole construction are omitted: choose n avoiding all affected rows.

The same argument with real-valued continuous maps shows f(p)=f(q): for large n both sequences have values uniformly within any prescribed epsilon of their respective apex values, and their common limit has to be close to both. Thus the two apices are functionally indistinguishable in the quotient, while they can still have disjoint open neighborhoods.

## 3. A fair countable iteration

Begin with two points p_* and q_* in separate components. Attach the first double fan between them. Thereafter choose, fairly, each as-yet-unprocessed source point other than p_* and attach a double fan between that point and p_*. Every operation creates countably many new source points; all are put into the schedule.

One precise fair schedule is to give a point born at stage k an injective natural-number priority obtained by pairing k with its index in an enumeration of the countably many new points at that stage. At each step process the available unprocessed point with least priority. Each point is eventually processed because there are only finitely many smaller priorities. Reusing p_* infinitely often causes no issue: at each finite stage there are only finitely many fan wedges, and later continuous extensions below inherit the apex label on the whole new fan, uniformly at the apex.

Let W_j be the complete source after j operations. Let W_infty be their increasing isometric union. Equip it with the consistent bounded-component ultrametric, and let V be its metric completion. Equivalently complete each component separately, retaining distance two between components. There are countably many components and countably many points in W_infty, so V is separable, completely metrizable and zero-dimensional. The countable set of original source points W_infty is dense in V.

Retain exactly the already declared two-point equivalence classes and make every other point, including every new completion point, a singleton class. Let R be this equivalence relation, E=R minus the diagonal, and let Y=V/R with the quotient topology.

The quotient has at least two points because p_* and q_* are distinct singleton classes. No limit point is added to a matching class implicitly.

## 4. The matching remains closed discrete after completion

Components in V stay at distance two, so a convergent sequence of ordered matching pairs eventually has a fixed component in each coordinate. Each matching pair joins one component already present before its operation to one fresh B_n component born during that operation. Therefore, for any two fixed distinct components, all matching pairs between them come from the single operation at which the younger component was born, and one fixed n in that operation.

On the older-component side, the endpoints are contained in at most two A rows with that n. Their points are uniformly separated by at least 2^(-n). If both apices belong to the same old component, the cross distances of the two rows are still at least 2^(-n). These distances never change, including after completion. Consequently a convergent sequence of distinct matching pairs in those two components is impossible.

Every individual matching pair is isolated for the same reason. Since the ambient square is metrizable, the absence of any convergent sequence of distinct members shows E is closed discrete. All pairs lie between different source components, hence stay distance two away from the diagonal. The relation R=diagonal union E is closed. It has only countably many nonsingleton classes, all of size two.

## 5. Source-component retractions

These are retractions of the ultrametric SOURCE, not of any quotient. They are not required to respect matching pairs, and generally do not.

Fix j and a component C already present in W_j. Every later fan attached in this component has a canonical retraction to its apex. This retraction, identity on the preceding space, is 1-Lipschitz by the max-distance rule. Composing these retractions gives compatible 1-Lipschitz maps from all later portions of C to C intersect W_j. The target is complete, so the map extends uniquely to the completed component C in V. Denote it by pi_(j,C).

For every x in a fixed completed component, pi_(j,C)(x) converges to x as j tends to infinity through stages containing the component. Indeed, given epsilon, choose a source node w within epsilon of x. It belongs to some W_J. For all j>=J, the retraction fixes w and is 1-Lipschitz, so the ultrametric inequality gives

    d(x,pi_(j,C)(x)) <= d(x,w) < epsilon.

For a component born after a chosen starting stage, we similarly use its retraction onto its complete birth fan B_n.

## 6. Extending disjoint saturated open sets

Suppose O_0 and O_1 are disjoint open subsets of W_j, each saturated for the matching relation present at that stage. Mark their points with labels 0 and 1 respectively; all other old points are unlabelled. We extend these two OPEN sets, not a clopen partition: the unlabelled points are essential.

At each subsequent operation, give every new A point at an apex the label of that apex, or leave it unlabelled if the apex is unlabelled. In each new B_n, leave r_n unlabelled, and give b^p_(n,m) and b^q_(n,m) the labels of their matching A points. This preserves disjointness and saturation of the labels. It produces open label sets at the new finite stage: old-component extensions are inverse images under the fan retractions, and in B_n any set of nonroot points is open.

This has a precise extension to V. On each component already present at stage j, take the inverse image of O_i under pi_(j,C). On a component born later, first perform the finite-stage label recursion through its birth, and then take the inverse image of that labelled subset of the birth fan under the retraction onto the birth fan. The labelled subset is open because it omits the root and consists of isolated nonroot points. The resulting global sets U_0,U_1 are open and disjoint in V, since components are open and the retractions are continuous.

All later local fan points inherit the label of their attaching point under these component retractions. Thus the finite-stage recursion agrees with the definition on V, and every declared matching pair has either the same label at both endpoints or no label at both. Therefore U_0 and U_1 are saturated for the full R. On old components their restriction is exactly the prescribed inverse image under pi_(j,C).

## 7. Hausdorffness

First the quotient Y_j=W_j/R_j is Hausdorff at each finite stage. This is true initially. Under one double-fan operation, disjoint saturated open neighborhoods of two old classes extend by the rule just given for one stage. A new pair point is isolated and closed at that stage, since both its representatives are fresh isolated points. For each new root r_n, the set consisting of the entire B_n and the matching A rows is saturated and clopen in W_(j+1): B_n is a component, and each fixed A row is open and closed, being made of isolated points uniformly separated from the old space and the other fan levels. These branch sets separate r_n from all old classes and from roots in other new components; an isolated-pair singleton separates it from any new pair point in its own branch. This proves the induction.

Now let x,y in V be inequivalent. Choose j large enough that their components are already present. Their component retractions converge to x,y. Since R is closed and (x,y) is outside R, for some sufficiently large j the two points pi_(j,Cx)(x) and pi_(j,Cy)(y) are inequivalent in W_j. (The relation restricted to W_j is exactly R_j, as old points never enter new matching pairs.)

Separate their classes in the Hausdorff Y_j, and pull those neighborhoods back to disjoint saturated open sets O_0,O_1 in W_j. Extend them by section 6. The extended sets contain x and y respectively because, on their old components, they are precisely the inverse images under the corresponding retractions. Their images under the final quotient map are disjoint open neighborhoods. Hence Y is Hausdorff.

## 8. Connectedness and the finite-cut property

Any continuous map Y→{0,1} pulls back to a continuous matching-invariant map V→{0,1}. Section 2 forces equal values at the two apices of every gadget. The fair star schedule therefore forces every source node to have the value at p_*. These nodes are dense in V, so the function is constant. Thus Y is connected.

More generally, if a continuous binary function on V fails equality at only finitely many matched pairs, the finite-error version of section 2 again forces every source node to have the same value. Consequently the function is constant and in fact violates no pair. In the cut subgroup on matching indices, every finitely supported member is zero.

Every continuous real-valued function on Y is also constant, by the real-valued version of section 2 and density. This is consistent with Hausdorffness because Y is very far from completely regular.

## 9. Why this is not the sought nonsplitting cut family

Index each matching pair by its gadget, row n, sequence index m, and side p or q. Partition the pairs by parity of m. Either parity independently preserves the apex-forcing argument: for each fixed n, the retained b points on each side still form a sequence converging to r_n. Thus each parity already forces every continuous matching-invariant binary function to be constant. The two cut-hitting subfamilies are disjoint.

The construction therefore settles only the connected-Hausdorff-quotient feasibility question, not biconnectedness or the Hindman realization problem. It also shows why arguing that every such quotient must be totally separated cannot work.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
