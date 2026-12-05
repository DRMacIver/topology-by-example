# Light countable resolutions: port and reflection boundaries

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

This note records direct arguments about the actual light-resolution route. The reference-vector construction in section 5 now supplies a positive resolution, conditional only on the previously audited Polish strip seed with Baire clopen reflection. Its independent audits by N and P2 pass. Section 6 checks the stronger boundary-port deletion property needed for the separate genealogical obstruction to biconnectedness. The carrier lookup is recorded separately in `n-countable-carriers.md`.

## 1. Exact clopen reflection with finite-to-one carrier ports is trivial

Assume:

- Z is normal and totally disconnected;
- V is a Baire T1 space and p:Z->V is a continuous surjection;
- the clopen subsets of Z are exactly the inverse images of the clopen subsets of V;
- F is closed discrete in Z, and D=p(F) is dense in V;
- g:V->Y is continuous, Y is countable T1, and g restricted to D is finite-to-one.

Then V and Z are countable discrete spaces, and p is a bijection. No uniform bound on the finite port fibers is required.

The closed sets g^-1{y}, y in Y, cover V. Baire's theorem implies that the union of their interiors is dense: every nonempty open subspace meets the interior of some member of the closed cover. An interior U meets D in a finite set. Since D is dense, that finite set is dense in U; since V is T1, it is closed, so U is precisely that finite set. Every point of the finite open T1 subspace U is isolated in V. Consequently the isolated points D_iso of V form a dense open subset and lie in D.

For an isolated d, p^-1{d} is clopen. Every relatively clopen subset of this fiber is clopen in Z and, by exact reflection, either contains the whole fiber or misses it. The fiber is connected, hence a singleton by total disconnectedness. That singleton belongs to F since d is in p(F).

Therefore p^-1(D_iso) is both open (a union of isolated points) and closed (a subset of the closed discrete F). Exact clopen reflection and surjectivity make D_iso clopen in V. Since it is dense, it equals V. Every fiber is now a singleton, and both V and Z are discrete. Finally finite-to-one g on D=V, with countable target, makes them countable.

This excludes the injective-port case and its entire finite-to-one extension. A nontrivial countable-carrier construction through this exact reflection must have infinitely many DISTINCT port coordinates of one label in some fiber. Merely duplicating ports at the same coordinate does not remove this obstruction.

## 2. Countable scattered reflections have no nonsingleton fibers

Suppose instead that p:Z->V is an exact clopen reflection as above, Z is normal and totally disconnected, and V is countable, Hausdorff, zero-dimensional, and scattered. Then every p-fiber is a singleton, without any port hypothesis.

The p-fibers are the quasicomponents: points in one fiber are not separated by a clopen of Z, and distinct fibers are separated using zero-dimensionality of V. If the set J of labels with nonsingleton fibers were nonempty, scatteredness would give a label v isolated in J. Choose a clopen U in V with U intersect J={v}. In the normal clopen subspace Z'=p^-1(U), the complement of Q=p^-1{v} is countable, since all its other fibers are singletons.

If Q were disconnected, its two nonempty closed sides could be assigned values 0 and1 by a continuous function f:Z'->[0,1], using normality. Pick t in (0,1) outside the countable image f(Z' minus Q). Since f(Q) is contained in {0,1}, the function never takes t. Thus f^-1([0,t)) is clopen in Z' and separates Q, contradicting its quasicomponent property. Hence Q is connected and therefore a singleton, contradiction.

In particular a countable Polish zero-dimensional reflection cannot supply the nontrivial strip fibers: a countable Polish space is scattered.

## 3. Monochromatic incidence forests do preserve totally disconnected fibers

There is a valid sufficient condition for the fiber side of an amalgam. Suppose complete metrizable totally disconnected pieces are glued along closed discrete port sets, normalized so that distinct ports in each piece have distance at least one. Let a continuous map of the resulting metric amalgam to a T1 carrier assign every core point and every piece point its label. For a fixed label y, assume every closed piece fiber Z_i(y) is totally disconnected.

Form its incidence multigraph: one node for each core point of label y, one node for each nonempty piece fiber, and one edge for each port in that fiber, joining its piece node to its core node. If this graph is a forest, the global fiber over y is totally disconnected.

For a tree component, collapse every branch outside one chosen piece to its unique attachment port in that piece. This gives a continuous retraction onto that totally disconnected piece. The retractions separate every two distinct points: for points in one piece use its identity retraction; for points farther apart use a piece along their unique incidence path, whose two attachment ports are distinct. Thus no connected subset contains two points. A component consisting only of an isolated core point is already trivial.

The unit separation of ports supplies the required local continuity in the metric amalgam. A path of length less than one cannot pass between two distinct core points. At a noncore point, one can additionally stay away from the closed discrete set of ports with labels different from y. Hence the topology of the fiber locally agrees with the corresponding tree amalgam, and its different incidence components are open in the fiber. Shortcuts through other labels do not alter this conclusion.

This condition allows infinitely many ports of one label in a piece. It is therefore not excluded by section 1. It does not establish connectedness of the whole amalgam.

## 4. Why simple equality relays do not supply connectedness after unrolling

One tempting repair uses two ports lying in the same quasicomponent of a strip piece. Every global clopen has equal values at those ports, even though the piece and the eventual carrier fiber are totally disconnected. Such duplicate-coordinate ports can be added finitely to the closed discrete port set.

However, equality relays alone cannot repair a monochromatic incidence forest when a piece fiber has ports in two different quasicomponents of the full piece. To see this, split every piece node of the incidence forest into one node for each of its port quasicomponent classes. The resulting graph records exactly the unconditional equalities supplied by those classes.

Two ports at the same original piece node but in different classes cannot be joined in this split graph. Any such joining path would, after restoring the original piece node, give an alternative path between its two incident ports and hence a cycle in the original forest. Thus the split graph has different components, which can be assigned different binary values while satisfying every unconditional equality.

For the standard strip reflection, distinct horizontal port coordinates are clopen-separated in the full piece. Section 1 forces at least one same-label fiber to contain infinitely many distinct such coordinates in any nontrivial finite-to-one-avoiding attempt. A proof that all core ports of that label have the same color therefore cannot rely only on tree-arranged duplicate-coordinate relays.

This is an obstruction to that connectedness proof, not to all forest constructions. An arbitrary assignment satisfying port equalities need not extend continuously across the infinitely many horizontal coordinates. A successful construction must use infinite continuity constraints while proving both connectedness and the absence of monochromatic incidence cycles. The reference-vector construction below does exactly this; it does not try to force equality within a label by equality relays alone.

## 5. The reference-vector construction passes the light-fiber audit

Assume the previously audited seed Z is Polish and totally disconnected, with a continuous surjection p onto Baire space V and exact clopen reflection: every clopen of Z is p^-1(U) for a clopen U of V. Assume also a countably infinite closed discrete port set F such that p restricted to F is a bijection onto a countable dense subset D of V. The ports are automatically a clopen transversal: a nonempty pulled-back clopen has a nonempty open image U, which meets D. Let Y be any nontrivial countable first-countable connected T1 space.

For each y choose a nested neighborhood base U_n(y) with U_0(y)=Y and intersection {y}. Give the underlying set Y the fan topology W_y: all points other than y are isolated, and U_n(y) form the neighborhood base at y. The corresponding ultrametric is complete, since each distance level is uniformly discrete and a Cauchy sequence changing levels can only converge to y. The identity q_y:W_y->Y is continuous.

### Closed fan embedding entirely in the port coordinates

This needs no countable-dense-homogeneity theorem. Identify V with N^N and choose an apex d in D. Put each fan distance level U_n(y) minus U_(n+1)(y) injectively into distinct child cylinders

    [d|n concatenated with a],     a different from d(n),

choosing one point of D in each cylinder. Every level is closed discrete in its clopen annulus. Outside d, a point lies in a single such annulus, and the selected set is closed there; cross-level accumulation can occur only at d, which is included. The resulting image is a closed copy of W_y, with exactly the prescribed fan topology.

A nonempty closed subset W of Baire space is a retract. Its complement is partitioned by the cylinders [s] for which [s] misses W but the parent cylinder [s^-] meets W. Choose w_s in W intersect [s^-], map [s] constantly to w_s, and leave W fixed. This is continuous on the complement. At a point of W, an argument sharing its first N coordinates either lies in W or belongs to a minimal missing cylinder of length greater than N; the chosen image still shares those N coordinates. Thus the map is continuous everywhere. Apply this to obtain a retraction s_y:V->W_y and put g_y=q_y composed with s_y. The selected port with coordinate w in W_y has label g_y(w)=w.

### Core vectors and the connectedness argument

Start with one reference core point r_z of each label z in Y. For every core point k of label z, form the vector R^k with entry k at z and entry r_w at every other label w. Include the base vector R=(r_w).

More formally, let K_0 be the set of reference cores. At stage m, for every k in K_m and every y in Y attach a fresh copy Z_(m,k,y) of the seed. Its selected fan ports W_y are identified with the vector entries R^k_w, one at each label w. Every other port is identified with its own fresh core point, labelled by its g_y-image; all these fresh points are different across ports and across copies and lie outside K_m. Let K_(m+1) be their union with K_m. The base vector occurs already when k is one of the reference points. The final core is the union of the K_m, and every core point participates in all its required fan tests at a later stage. There are only countably many pieces and cores. Every port map into the core is injective, because selected entries have distinct labels and all other entries are fresh.

If a binary function on the amalgam is continuous, its restriction to each seed factors through a continuous binary function on V. On the selected W_y ports this gives the SAME vector coloring of Y, continuous at y. Since copies for all y are present, that vector coloring is continuous on Y and hence constant. The base vector is constant. Every R^k agrees with it at some label other than the label of k, so its constant is the same. Thus all core points have one color. The clopen-transversal property of the ports forces the same color throughout every piece, proving connectedness.

This is the step which avoids the equality-relay obstruction: comparisons use whole reference vectors and continuity on the connected carrier, not an assumption that the individual fibers already have constant colors.

### Uniform metric continuity of the label map

First normalize the seed to a compatible complete metric d_0 bounded by one, with distances between distinct ports exactly one. One standard direct normalization starts with a complete metric, chooses a locally finite family of disjoint bump neighborhoods of the closed discrete F, and maps each port to a different unit basis vector of a normed space using continuous bump functions. Adding the resulting norm-distance pseudometric to the original metric and truncating at one is compatible and complete and gives the required port distances. For every carrier label z and neighborhood index n, use normality to choose a continuous function equal to one on ALL ports of label z and equal to zero outside the inverse image of U_n(z). The two closed sets are disjoint because the port set is closed discrete and the label map on the piece is continuous. Enumerate Y by distinct natural numbers e(z), and assign the fixed weights delta_(z,n)=2^(-e(z)-n-2). For a piece i with label map f_i=g_y composed with p, let u_(i,z,n) be the chosen function, and set

    d_i(x,x')=min(1, d_0(x,x')
        + sum_(z,n) delta_(z,n) |u_(i,z,n)(x)-u_(i,z,n)(x')|).

The uniformly convergent sum is continuous; domination of d_0 preserves completeness. The weights are the same in every piece.

The resulting piece metrics are still compatible and complete, and the ports still have distance one. At a core point of label z, the weight belonging to (z,n) gives a uniform positive radius whose points all map into U_n(z), across every incident piece. A path of length less than one cannot visit a different core point. At a noncore point, a sufficiently small ball remains in its own piece. Hence the global label map is continuous.

Take the shortest-chain metric after the indicated port identifications. Each piece remains isometric: an excursion leaving through one port and returning through a different one has length at least one, while every within-piece distance is at most one; returning through the same port cannot shorten a distance by the triangle inequality. Distinct cores have distance at least one; cores which share a piece have distance exactly one.

For completeness, let x_n be Cauchy. If its distances to the core tend to zero, choose nearby core points; they form a Cauchy sequence in the one-separated core and are eventually one fixed core, to which x_n converges. Otherwise a subsequence stays a positive distance from the core. A sufficiently small Cauchy tail around one such term cannot leave its piece, so completeness of that piece supplies the limit. This also covers a subsequence staying away from the core when the full sequence does not have a positive lower bound. The amalgam is separable because a countable union of countable dense sets from its countably many pieces is dense (include the countable core). Distinct reference cores make it nontrivial, and they make the label map onto Y.

### Closed totally disconnected fibers, with the correct retraction claim

For each label z, every new piece fiber attaches to exactly ONE old z-core point and otherwise to fresh z-core points. Thus its incidence graph grows as a tree rooted at r_z. Each piece fiber is closed and totally disconnected, because Y is T1 and each seed is totally disconnected. Section 3's retractions therefore separate every pair of points in the global fiber.

The retractions should be claimed continuous, not globally 1-Lipschitz in the ambient metric. A short ambient shortcut can use one core point of a different label and shorten distances between distinct z-branches. Local continuity suffices: near a noncore point the retraction is identity or constant on its piece; near a z-core, balls of radius less than one see only incident pieces, with the usual wedge continuity. The continuous label map makes every fiber closed.

Thus the construction gives a nontrivial connected Polish space continuously mapping onto Y with countably many closed totally disconnected fibers. This resolves that light-resolution boundary. It does NOT prove biconnectedness of the source: two connected subsets can have intersecting images while meeting different points of the same totally disconnected fiber. No transfer of biconnectedness is asserted.

## 6. Arbitrary boundary-port deletion preserves the full reflection

This lemma concerns the UNTHINNED upper seed, one possible implementation of the abstract hypotheses in section 5. That section does not assume singleton projection fibers over ports. A separate implementation, used in P2's audit, is the THIN seed with singleton port fibers and a split-Cantor Baire reflection. For that implementation deletion removes entire coordinate fibers, and the appropriate reflection is V minus p(A). The full-V conclusion below is asserted only for the unthinned implementation, using the previously audited Baire-trace model in P3's notebook. Write C for the original Cantor horizontal space, J for the countable union of all jump-coordinate sets, and Q for the countable dense set chosen in C minus J. The reflection space is V=C minus Q. If Omega is the open upper side of the boundary row D_0, then

    Z = M_0 union (Y intersect Omega), restricted to V times R,
    F = M_0,
    p = horizontal projection.

Let A be ANY subset of F, and put Z_A=Z minus A. Then p_A=p restricted to Z_A remains onto V, and

    C(Z_A,{0,1}) = {h composed with p_A : h in C(V,{0,1})}.

In particular the reflection remains the WHOLE V. Deleting a midpoint does not delete its upper fiber. This is stronger than a factorization over V minus p(A), which would not even be the codomain of the unchanged projection of all remaining points.

### Generic-ray constancy is unchanged

The removed points belong only to M_0. Every internal midpoint M_j, j different from 0, survives. The generic coordinate set V minus J, all its upper fibers, the open upper domain, and the internal completed rows are unchanged. The generic upper domain is Polish. The Baire interface proof for a binary coloring therefore applies verbatim: a mixed generic ray gives an interface, a closed internal row captures an open part of that interface, and a nearby surviving internal midpoint is approached from opposite colors, contradicting continuity. Neither the boundary midpoints nor their colors enter that argument.

There is also no loss of generic density. Every point in the upper domain is a limit of actual generic upper points by the original density lemma, all of which remain in Z_A. Each retained boundary midpoint is approached from the exposed left side by such generic points. Thus actual generic upper points are dense in Z_A.

### Every upper fiber and retained midpoint has one color

Let f:Z_A->{0,1} be continuous. If two surviving upper-domain points on the same horizontal coordinate had opposite colors, choose monochrome rectangles around them inside Omega. Their horizontal windows overlap in a neighborhood of that coordinate. There is a generic coordinate in that overlap, and the corresponding generic upper fiber has actual points in both rectangles. Generic-ray constancy then contradicts the two opposite colors. Thus the whole surviving upper fiber is monochromatic at every coordinate, including the coordinates of deleted boundary ports.

If a boundary midpoint remains, take its monochrome rectangle strictly inside the boundary jump. Generic upper points approach it from the exposed left side. A monochrome rectangle around any surviving upper point at the same coordinate has a horizontal neighborhood on both sides; its overlap with that exposed-side interval contains generic coordinates. A generic upper ray meets both rectangles, so its constancy forces the midpoint and upper fiber to have the same color.

Every coordinate still has surviving upper-domain points, by the residual-fiber lemma; these points were not boundary ports and hence were not deleted. We can consequently define h(c) to be the common color of that upper fiber. The preceding argument gives f=h composed with p_A.

### Continuity holds even at coordinates whose midpoint was deleted

Fix c in V and an upper-domain point x over c. A monochrome rectangle around x, contained in Omega, supplies an open horizontal neighborhood U of c such that every generic upper fiber over U has h(c)'s color. Shrink the rectangle if necessary so that its vertical interval stays above the boundary graph for all coordinates in U. Generic-ray constancy extends this color along each such generic upper fiber.

Any surviving point over any coordinate in a smaller U is a limit of those same-colored generic upper points: this is ordinary generic density at upper points and the exposed-side density at retained boundary midpoints. The corresponding color class of f is relatively closed in Z_A, so every such point has that color. In particular h is constant on U. The argument uses an upper point, not the boundary midpoint, so it also applies when the port over c has been deleted. Hence h is continuous everywhere. The reverse inclusion in the displayed equality follows from continuity of p_A.

Since F is closed discrete, every A subset F is closed in Z, so Z_A is open in the Polish Z and remains Polish. This observation is not required for the factorization argument; the argument only needs the unchanged generic upper domain for its Baire step.

### The fresh-port consequence for a selected fan

Let W be a closed countable subset of V contained in D=p(F), as in the selected fan construction. Baire space has no isolated points, so W is nowhere dense: every singleton is nowhere dense, and a nonempty open subset of the Baire space cannot be countable. Consequently D minus W is dense in V. If A consists of any selected ports over W, all ports over D minus W survive. If f on Z_A gives these fresh ports one common color, its continuous factor h gives dense D minus W that color and hence gives all of V that color. Therefore f is constant on the whole residual piece.

This proves exactly the seed input needed for the two-genealogy audit. It establishes neither the genealogical construction itself nor biconnectedness; that separate assembly must account for all selected roots, parented copies, and their disjointness.

## 7. Boundary-port deletion in the thin split-Baire implementation

For clarity, this is a separate audit of the seed used in P2's sections 2, 3, and 19–20. Let Z be the THIN upper strip, so a boundary coordinate has only its retained midpoint. Form the compact split Cantor space C* by replacing every boundary coordinate b by consecutive points b^-<b^+. Remove all b^+ to obtain the zero-dimensional Polish Baire reflection V. The coordinate map p:Z->V sends the boundary midpoint to b^- and has singleton fibers exactly over the dense countable port-coordinate set D. At nonboundary coordinates V has the ordinary Cantor neighborhoods; at b^- its basic neighborhoods are left-sided intervals including b^-.

For any subset A of the boundary ports F, put E=p(A), Z_A=Z minus A, and V_E=V minus E. Then p_A:Z_A->V_E is a continuous surjection and

    C(Z_A,{0,1}) = {h composed with p_A : h in C(V_E,{0,1})}.

Indeed every internal retained midpoint survives, and all generic upper fibers are unchanged. Thus the generic-ray constancy argument described in section 6 applies without alteration: its Polish generic domain and Baire interface localization use no boundary midpoint. Generic actual points remain dense at every surviving seed point; retained boundary points are approached from the left. As before, opposite colors at two points of a nonboundary fiber would yield a generic ray meeting opposite-colored upper rectangles. Hence every surviving fiber is monochromatic. All nonboundary fibers remain nonempty, while precisely the singleton fibers over E have disappeared. This defines h uniquely.

At a nonboundary coordinate, a monochrome upper rectangle forces every generic ray over a smaller ordinary horizontal neighborhood to have one color. Generic density and relative closedness of the color class then force every surviving point over that neighborhood to have that color. Hence h is locally constant there in V_E. At a retained boundary midpoint b^-, a monochrome rectangle inside its jump colors every generic ray sufficiently close on the exposed left side. All surviving fibers at those left coordinates have that color, by generic density, and the midpoint itself has it. This is a left-sided neighborhood of b^- in V_E, exactly the required continuity condition. No right-sided continuity is claimed. Pullback gives the reverse inclusion.

This independently checks the boundary-only special case of P2's countable-deletion crossing statement. No deletion of upper points, no thinning of the internal bridge families, and no new Baire argument on V_E are needed.

If the deleted ports lie in a selected closed countable fan W subset D, then D minus W is dense in V and lies in V_E. It is consequently dense in V_E. A binary coloring assigning one common color to all those unselected fresh ports has constant factor h and is constant on Z_A. This is the precise boundary-deletion input for the two-genealogy argument with the THIN seed. The unthinned implementation in section 6 has the stronger full-V factorization, but the two proofs should not be conflated.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
