# Round 2, cluster I: arcs, Rothberger, weak separation

Definitions read from the pages: *path* = continuous map from [0,1]; *arc connected* = distinct points are
joined by an **injective** path; *connected by embedded arcs* = distinct points are joined by a
homeomorphism of [0,1] onto a subspace. Rothberger and strategically Rothberger quantify over nonempty open
covers. No property here carries a separation axiom.

Summary of the underlying facts:

1. **The suspicion in the first bullet is false.** Embedded arcs plus Rothberger do not force triviality: the
   space A_∞ below (an infinite simplex whose n-th vertex "absorbs" the previous face cofinitely) is
   connected by embedded arcs, strategically Rothberger, T₁, has cardinality 𝔠. What *is* true
   (Theorem W, §1): **arc connected + Rothberger + weak Hausdorff ⇒ at most one point** (so also with T₂ or
   KC). A_∞ is T₁ but not weak Hausdorff, so weak Hausdorff cannot be weakened to T₁, and no size
   restriction survives without it.
2. **Arc connected + locally countable ⇒ at most one point** (§7, impossible).
3. One absorption gadget, the *cofinite cluster* D and the *absorbing point* z attached to a wedge
   G ∨ (half-plane), gives spaces connected by embedded arcs that retract onto any nice G, so carry the
   homology/π₁ of G while failing every Hausdorff-type property (§4, §5).
4. A topology on [-1,1] in which points m_n absorb a right tail at p_n gives semi-Hausdorff, (locally) arc
   connected, not (locally) connected by embedded arcs (§6).
5. Co-countable open sets of ℓ² give arc connected, locally arc connected, strategically Rothberger, not
   hemicompact/σ-compact/weakly locally compact (§2).
6. rothberger + not-strategically-rothberger stays **open in ZFC** here (consistent under CH) (§3).

---

## §0 Two general lemmas used throughout

**Lemma E1 (connected by embedded arcs ⇒ T₁).** If x ≠ y, let f be an embedded arc from x to y with image
A. A is Hausdorff, so some relatively open V ∋ x of A misses y; V = U ∩ A with U open in X, and U ∋ x, y ∉ U. ∎

**Lemma E2 (absorption topologies).** Let E be a metric space, and let τ be the family of E-open sets
U satisfying finitely many conditions of the forms

- (cofinite cluster) if U meets D then D ∖ U is finite, where D ⊆ E is infinite, closed and discrete;
- (absorbing point) if z ∈ U then B ∖ U is finite, where z ∈ E and B ⊆ E ∖ {z} is closed,

with D, B, {z} pairwise disjoint. Then τ is a topology coarser than that of E (unions and finite
intersections preserve each condition: a union containing z or meeting D does so through one member; finite
unions of finite sets are finite). An E-arc C ⊆ E (a subset homeomorphic to [0,1] in E) is an embedded arc
of (E, τ) provided **z ∈ C ⇒ C ∩ B is finite**.

*Proof.* τ ⊆ topology of E, so it suffices that each c ∈ C has, for each ε > 0, a τ-open U ∋ c with
U ∩ C ⊆ B_C(c, ε) (the ε-ball of c in C): then every relatively E-open subset of C is a union of such traces.
Let K = C ∖ B_C(c, ε), compact, hence E-closed, c ∉ K. C ∩ D is finite (compact meets closed discrete
finitely).
- c ∉ D ∪ {z}: U = E ∖ (K ∪ D ∪ {z}) is E-open (D ∪ {z} closed), satisfies both conditions vacuously.
- c = z: U = E ∖ (K ∪ D). Then B ∖ U ⊆ B ∩ K ⊆ B ∩ C, finite by hypothesis; U misses D.
- c ∈ D: U = E ∖ (K ∪ {z}). Then D ∖ U ⊆ D ∩ C, finite; z ∉ U.
In each case U ∩ C = C ∖ K = B_C(c, ε). ∎

Also: points outside D ∪ {z} have their E-neighbourhood base in τ (small E-balls avoiding the closed set
D ∪ {z}); τ restricted to D is the cofinite topology on D (an open set meeting D contains all but finitely
many points of D, and conversely D ∖ F is the trace of E ∖ (F ∪ {z}) for finite F).

---

## §1 embedded-arc-connected + rothberger + third: **space A_∞** (ZFC)

**Construction.** Let z₀, z₁, z₂, … be vertices and Δⁿ the simplex spanned by z₀, …, zₙ, each a face of
the next; Δ^∞ = ⋃ Δⁿ with the weak topology (U open iff U ∩ Δⁿ is open in Δⁿ for all n), which is
Hausdorff and induces the Euclidean topology on each Δⁿ. Z = {zₙ} is closed and discrete (each Δⁿ contains
finitely many). The space **A_∞** is Δ^∞ with the topology τ: U is open iff U is weakly open and

    for every n ≥ 1, zₙ ∈ U ⇒ Δⁿ⁻¹ ∖ U is finite.

(Same verification as Lemma E2 that this is a topology.)

**Embedded arcs.** For a Euclidean arc C in some Δᴺ, if every zₙ ∈ C has C ∩ Δⁿ⁻¹ finite then C is an
embedded arc of A_∞. Proof as in Lemma E2: for c ∉ Z take U = Δ^∞ ∖ (K ∪ Z); for c = zₙ take
U = Δ^∞ ∖ (K ∪ (Z ∖ {zₙ})), which is weakly open, contains no other vertex, and has
Δⁿ⁻¹ ∖ U ⊆ (C ∩ Δⁿ⁻¹) ∪ {z₀, …, zₙ₋₁}, finite. Given distinct x, y ∈ Δᴺ, let
C = [x, z_{N+1}] ∪ [z_{N+1}, y] (straight segments in the cone Δᴺ⁺¹ over Δᴺ; they meet only at the apex).
z_{N+1} ∈ C and C ∩ Δᴺ = {x, y}. Any other vertex on C is x or y, say x = z_m (m ≤ N): the edge [z_m, z_{N+1}]
misses Δᵐ⁻¹, and a point (1−t)y + t z_{N+1} lies in Δᵐ⁻¹ ⊆ Δᴺ only for t = 0, so C ∩ Δᵐ⁻¹ ⊆ {y}.
Hence **A_∞ is connected by embedded arcs**, so also arc connected, path connected, connected.

**Strategically Rothberger (hence Rothberger).** Strategy for the second player: on turn 2k choose a member
containing z_{k+1}; it contains Δᵏ minus a finite set F_k. On odd turns cover, one per turn, the points of
F₀, F₁, … in a dovetailed order (each F_k is known once turn 2k is played). A point x lies in Δᵏ for all
large k; if no even-turn choice contains x then x ∈ F_k for such k and is covered on an odd turn. ∎

**Other values.**
- T₁ (Lemma E1); **not T₂**: every neighbourhood of zₙ contains all but finitely many points of Δⁿ⁻¹, so meets
  every neighbourhood of any y ∈ Δⁿ⁻¹ (which contains an uncountable Euclidean ball of Δⁿ⁻¹). Hence not R₁
  (in a T₁ space R₁ = T₂), **not locally Hausdorff** (every neighbourhood of zₙ contains such a pair), not
  regular.
- **Not KC, not weak Hausdorff, not CGWH:** Δⁿ⁻¹ (n ≥ 2), or any Euclidean arc in it, is a compact
  Hausdorff subspace (τ is coarser than the weak topology, which is Euclidean on Δⁿ⁻¹, and the trace is
  Euclidean by the arc lemma) whose closure contains zₙ.
- **Not first countable** at zₙ: given neighbourhoods U_j of zₙ, the set Δⁿ⁻¹ ∖ ⋃_j(Δⁿ⁻¹ ∖ U_j) is
  uncountable; pick y in it with y not a vertex; V = Δ^∞ ∖ ({y} ∪ (Z ∖ {zₙ})) is open, contains zₙ, and
  contains no U_j.
- **Not extremally disconnected:** let U be a small open Euclidean ball whose weak closure lies in the
  interior of Δ² (no vertices, so U ∈ τ). The complement of cl_weak(U) ∪ Z is weakly open and contains no
  vertex, so it is τ-open: cl_τ U ⊆ cl_weak(U) ∪ Z. Every neighbourhood of z₃ meets U, so z₃ ∈ cl_τ U; but a
  τ-open set containing z₃ contains all but finitely many points of Δ², while cl_τ U ∩ Δ² ⊆ cl_weak(U) ∪
  {z₀, z₁, z₂} misses infinitely many. So cl_τ U is not open.
- **Not embeddable in any topological group** (so not-embeds-in-w-group): a topological group is regular
  (for open U ∋ e choose a symmetric open V with V² ⊆ U; then cl V ⊆ V V⁻¹ = V² ⊆ U; translate), subspaces
  of regular spaces are regular, and a T₁ regular space is T₂.
- **Nontrivial convergent sequence:** inside any embedded arc. Nondegenerate, at least three points,
  infinite, cardinality 𝔠; separable (the rational points of the simplices are weakly dense).
- **σ-compact and hemicompact; not compact.** Each Δⁿ is compact (weakly compact, τ coarser). If K is compact
  and not inside any Δⁿ, choose x_i ∈ K with each Δᵐ containing only finitely many x_i; S = {x_i} is weakly
  closed discrete. The sets X ∖ (S ∪ Z), U_i = X ∖ ((S ∖ {x_i}) ∪ (Z ∖ {x_i})) and
  W_z = X ∖ (S ∪ (Z ∖ {z})) (z ∈ Z ∖ S) are τ-open (each contains at most one vertex z_m, and
  Δᵐ⁻¹ ∩ (S ∪ Z) is finite), cover X, and each x_i lies only in U_i: no finite subcover of K. So the Δⁿ are
  cofinal among compact sets. Not compact: the open sets Nₙ ∖ (Z ∖ {zₙ}), with Nₙ a thin weak
  neighbourhood of Δⁿ missing z_{n+1}, cover with no finite subcover. Lindelöf, Menger (σ-compact).
- Unknown here: homology, homotopy type, sobriety (not attempted).

So every third from the cluster that is one of: at-least-three-points, nondegenerate, not-finite,
has-nontrivial-convergent-sequence, not-first-countable, not-extremally-disconnected,
not-embeds-in-w-group, not-t2, not-r1, not-regular, not-kc-space, not-locally-hausdorff,
not-weak-hausdorff, not-cgwh, not-compact, not-countable, strategically-rothberger is witnessed by A_∞.
Homology-type thirds (e.g. not-finitely-generated-homology) are **not** settled by it.

**Theorem W (the exact boundary).** An arc connected, Rothberger, weak Hausdorff space has at most one
point. (Weak Hausdorff follows from KC, hence from T₂: images of compact sets are compact, hence closed.)

*Proof.* Let γ be an injective path from x to y ≠ x. Every closed F ⊆ [0,1] is compact Hausdorff, so γ(F)
is closed in X by weak Hausdorffness; thus γ is a closed injective continuous map, an embedding onto the
closed set A = γ[0,1] ≅ [0,1]. A closed subspace of a Rothberger space is Rothberger (extend each cover of A
by traces to a cover of X by adding X ∖ A; selections of X ∖ A cover nothing of A, so the other selections
cover A). But [0,1] is not Rothberger: let the n-th cover consist of all open intervals of length 2⁻ⁿ⁻²; any
selection has total length < 1. ∎

A_∞ shows that T₁ (which embedded arcs force, Lemma E1) cannot replace weak Hausdorff.

---

## §7 arc-connected + locally-countable + (not-unique-path-class | not-finite-homeomorphism-group | not-countable-homeomorphism-group | not-abelian-homeomorphism-group): **impossible**

**Theorem.** An arc connected space in which some point has a countable neighbourhood has at most one point.
In particular arc-connected + locally-countable + nondegenerate is impossible.

*Proof.* Let x have a countable neighbourhood N ⊇ O ∋ x, O open, and suppose y ≠ x. An injective path γ
from x to y has γ⁻¹(O) open in [0,1] and containing 0, so it contains [0, ε) for some ε > 0; γ is injective,
so γ([0, ε)) is an uncountable subset of N. ∎

Each requested combination follows: a space with at most one point has a unique path class (empty: vacuous;
one point: the only path is constant and every two paths are equal) and a trivial homeomorphism group,
which is finite, countable and abelian.

---

## §2 arc-connected / locally-arc-connected + rothberger + (not-hemicompact | not-k-omega-1-space | not-sigma-locally-compact | not-weakly-locally-compact): **space X_ℓ** (ZFC)

**Construction.** E = ℓ² (separable Hilbert space; any infinite-dimensional Banach space works).
X_ℓ = E with τ = {∅} ∪ {U ⊆ E : U norm-open and E ∖ U countable}. A topology (countable unions of
countable sets are countable).

- **T₁** (E ∖ {y} ∈ τ), **hyperconnected** (nonempty open sets are co-countable, so meet), hence not T₂ and
  not connected by embedded arcs (on an uncountable subset A, two nonempty traces A ∖ C, A ∖ C′ with C, C′
  countable meet, so A is not Hausdorff).
- **Strategically Rothberger:** on turn 0 choose any nonempty member; it misses a countable set
  {c₁, c₂, …}; on turn k choose a member containing c_k.
- **Arc connected and locally arc connected.** *Fact:* if W ⊆ E is open and convex and C ⊆ E is countable,
  W ∖ C is arc connected by norm-continuous injective paths. Given p ≠ q in W ∖ C, take a 2-plane through
  them and the points w_s (s > 0 small) on one side of the perpendicular bisector of [p, q] inside W; the
  polygonal arcs p → w_s → q are injective and pairwise meet only in {p, q}, and there are uncountably many,
  so one misses C. A norm-continuous injective path is τ-continuous (τ is coarser). Every nonempty
  U ∈ τ is E ∖ C with C countable (and E convex), so U is arc connected in its subspace topology; thus
  every point has a base (all open sets containing it) of open arc connected sets.
- **Compact sets.** If K ⊆ X_ℓ is τ-compact, K contains no countably infinite S that is norm-closed and
  norm-discrete: otherwise {E ∖ S} ∪ {E ∖ (S ∖ {s}) : s ∈ S} is a τ-open cover with no finite subcover of
  K. In a metric space this means every sequence in K has a norm-convergent subsequence, so cl_E K is
  norm-compact, hence nowhere dense in ℓ².
- **Not σ-compact** (Baire: ℓ² is not a countable union of nowhere dense sets), hence **not hemicompact**,
  **not k_{ω,1}** (which requires a countable union of compact sets), **not σ-locally compact**.
- **Not weakly locally compact:** a compact neighbourhood would contain a co-countable, hence norm-dense,
  set, and its norm closure would be compact, so ℓ² compact.

---

## §6 arc-connected + not-embedded-arc-connected + semi-hausdorff; locally-arc-connected + not-locally-embedded-arc-connected + semi-hausdorff: **space X_q** (ZFC)

**Construction.** On [-1, 1] let p_n = 3⁻ⁿ, m_n = 2·3⁻ⁿ (n ≥ 1). τ: U is open iff U is Euclidean-open and

    for every n, m_n ∈ U ⇒ (p_n, p_n + δ) ⊆ U for some δ > 0.

(A topology; coarser than the Euclidean one; T₁.) Write M = {m_n}. Each pair p_n < m_n lies in
(3⁻ⁿ, 2·3⁻ⁿ], and these intervals are separated by gaps.

Closures: a set F is closed iff Euclidean-closed and, for each n, if F accumulates at p_n from the right
then m_n ∈ F. Hence cl_τ S = cl_E S ∪ {m_n : S accumulates at p_n from the right} (the added points are
isolated in ℝ-terms away from the p's, and accumulate only at 0, which is not a p_n, so no further right
accumulations arise).

**Semi-Hausdorff.** Let x ≠ y.
- x ∉ M ∪ {0}: take an open interval J ∋ x whose closure misses M ∪ {0, y}. J ∈ τ. cl_τ J is cl_E J plus
  at most one m_n (an isolated point of cl_τ J), so int cl J ⊆ int_E cl_E J = J. Regular open, omits y.
- x = 0: U = (−η, η) with 2·3^{−N−1} < η < 3^{−N} and η < |y|. U ∈ τ (it contains exactly the pairs with
  n > N, entirely). cl_τ U = [−η, η] (p_N > η), so int cl U ⊆ (−η, η) = U.
- x = m_n: U = (m_n − ε, m_n + ε) ∪ (p_n, p_n + δ), small enough to miss y and every other point of
  M ∪ {p_k}. cl_τ U = [m_n − ε, m_n + ε] ∪ [p_n, p_n + δ] (the only right accumulation is at p_n, and m_n is
  in it), and its Euclidean interior is U (p_n is not interior: nothing to its left). Regular open, omits y
  (including y = p_n).

**Locally arc connected (hence arc connected on [-1,1] via Euclidean paths).** Base at x ∉ M ∪ {0}: small
intervals avoiding M ∪ {0}; at 0: the intervals (−η, η) above; at m_n: the sets
U = (m_n − ε, m_n + ε) ∪ (p_n, p_n + δ). Euclidean paths are τ-continuous. In U, join u ∈ (p_n, p_n + δ) to
v ∈ (m_n − ε, m_n + ε) by γ: on [0, ½) move monotonically from u down towards p_n (never reaching it),
γ(½) = m_n, then Euclidean from m_n to v. It is injective and τ-continuous at ½ because every neighbourhood
of m_n contains (p_n, p_n + δ′).

**Not connected by embedded arcs; not locally.** Fix n and a, b with a = 0.9·3⁻ⁿ, b = 2.1·3⁻ⁿ, so [a, b]
contains p_n, m_n and no other point of M ∪ {p_k}. *Claim: no embedded arc A of X_q joins a and b.*
The sets L = [−1, m_n) and R = (m_n, 1] are τ-open (each m_k they contain has its p_k on the same side).
If m_n ∉ A, A ⊆ L ∪ R is disconnected; if m_n is an endpoint of A, A ∖ {m_n} is connected yet meets both.
So m_n is interior to A; let C₁ be the component of A ∖ {m_n} containing a; C₁ ⊆ L, and m_n ∈ cl C₁.
- [a, p_n] ⊆ C₁: if c ∈ (a, p_n] were missing, [−1, c) and (c, m_n) would be disjoint τ-open sets (the
  second contains no point of M) splitting C₁, which contains a and accumulates at m_n either from the left
  or at p_n from the right — both inside (c, m_n).
- C₁ meets (p_n, p_n + δ) for every δ: otherwise pick c′ ∈ (p_n, p_n + δ) ∖ C₁ and split C₁ by
  [−1, c′) and (c′, m_n) (it contains p_n and must reach the left side of m_n).
- Then p_n, m_n ∈ A have no disjoint neighbourhoods in A: a neighbourhood of p_n contains
  C₁ ∩ (p_n, p_n + ε), one of m_n contains A ∩ (p_n, p_n + δ). Contradiction with A Hausdorff. ∎
So X_q is not connected by embedded arcs. Every open W ∋ 0 contains a Euclidean interval about 0, hence
such an [a, b] for large n, so no open neighbourhood of 0 is connected by embedded arcs: **not locally
connected by embedded arcs**. (Arc connected and locally arc connected as shown; semi-Hausdorff; T₁; not
T₂, since p_n and m_n are not separated.)

---

## §4 embedded-arc-connected + (not-finitely-generated-homology | not-acyclic | semiregular | closed-retracts) + (not-t2 | not-r1 | not-k1-hausdorff | not-k2-hausdorff | not-kc-space | not-locally-hausdorff | not-sober | not-cgwh)

### The spaces Y_D(G) and Y_{D,z}(G) (ZFC)

Let G be a path-connected, arc connected metric space (below: the circle S¹, or the graph G_∞ = ℝ with a
circle tangent at each integer). Let H be the closed upper half-plane and E = G ∨ H (metric wedge, a point
g ∈ G identified with the origin of H). In H put D = {(0, n) : n ≥ 2} (closed discrete), B = [1, 2] × {0},
z = (3/2, 1).

- **Y_D(G)** = E with the cofinite-cluster condition on D only (Lemma E2).
- **Y_{D,z}(G)** = E with both the D condition and the absorbing point z over B.

**Connected by embedded arcs.** By Lemma E2 every E-arc not through z (or through z and meeting B finitely)
is an embedded arc. E ∖ {z} is arc connected (z is an interior point of H); from z, a straight segment
reaches any point of B meeting B only there, an arc inside H ∖ B reaches any other point of H, and the
segment from z to the origin followed by an arc in G reaches G.

**G is a retract.** r: Y → G, identity on G and constant g on H, is τ-continuous: r⁻¹(V) is E-open, and if
it contains z or a point of D then g ∈ V and r⁻¹(V) ⊇ H ⊇ B ∪ D. The subspace topology of G is its own
(G misses the closed set D ∪ {z}, so for E-open V the set V ∖ (D ∪ {z}) is τ-open with the same trace).
Hence H_k(G) is a direct summand of H_k(Y) and π₁(G) a retract of π₁(Y).

- G = S¹: **not acyclic, not simply connected, not unique-path-class** (nonempty, so equal to simple
  connectedness by the page), **not contractible** (a retract of a contractible space is contractible).
- G = G_∞: H₁(G_∞) is free of countably infinite rank, a summand of H₁(Y), so **H₁(Y) is not finitely
  generated: not finitely-generated-homology** (and not acyclic).

**Failure of Hausdorff-type properties (already in Y_D).** τ on D is the cofinite topology.
- not T₂ (two points of D), not R₁ (T₁ and not T₂), **not locally Hausdorff** (every neighbourhood of
  d ∈ D contains infinitely many points of D, pairwise inseparable).
- **not k₁-Hausdorff:** D is compact (cofinite) and not Hausdorff.
- **not KC:** D ∖ {d₁} is compact, and d₁ is in its closure.
- **not weak Hausdorff, not CGWH:** f: {0} ∪ {1/k} → Y, f(0) = d₁, f(1/k) = d_{k+2}, is continuous (an
  open set containing d₁ contains all but finitely many d's; an open set missing d₁ misses D) and its image
  D ∖ {d₂} is not closed.
- **not k₂-Hausdorff:** with K = {0} ∪ {1/k}, f(1/k) = g(1/k) = d_{2k+2}, f(0) = d₁, g(0) = d₂ (both
  injective into D, hence continuous as above); the coincidence set {1/k} is not closed.
- **not sober:** D is closed (its complement contains no point of D, and contains z with B entirely), and
  irreducible (cofinite subspace), and has no generic point (T₁, D infinite).
- **not first countable** at d₁ (diagonalise radii: given neighbourhoods U_j, each containing balls of
  radius ρ_{j,k} about d_k for k ≥ K_j, choose distinct k_j ≥ K_j and let V be the union of a ball about d₁
  and balls of radius ρ_{j,k_j}/2 about d_{k_j} and of radius 1/2 about other d_k; no U_j ⊆ V), while points
  of G are first countable: so **not homogeneous, not bihomogeneous**.

**Semiregular (Y_D(G)).** Closed sets of Y_D are the E-closed F with D ⊆ F or F ∩ D finite, so
cl_τ S = cl_E S, or cl_E S ∪ D if cl_E S ∩ D is infinite. Use the criterion on the page (for x ∈ W open find
open V ∋ x with int cl V ⊆ W).
- x ∉ D: V a small E-ball with closure inside W and missing D; cl_τ V = cl_E V ⊆ W.
- x ∈ D: W ⊇ D ∖ F; let V be a union of balls about the points of D ∩ W with pairwise disjoint closed balls
  inside W, radii → 0, so ⋃ of the closed balls is E-closed; V ∈ τ. cl_τ V = cl_E V ∪ D, and since E has no
  isolated points the finitely many extra points of D add no interior:
  int_τ cl_τ V ⊆ int_E(cl_E V ∪ (D ∖ W)) = int_E cl_E V ⊆ W.

**Absorbing point (Y_{D,z}(G)).** z is not a G_δ point (countably many neighbourhoods all contain
B minus a countable set), so **no G_δ-diagonal** (a G_δ-diagonal makes points G_δ); also not first
countable at z; not locally Hausdorff at z; B is a compact Hausdorff (Euclidean) subspace with z in its
closure (again not KC, not weak Hausdorff).

**Verdicts.**
- not-acyclic row × all eight: **Y_D(S¹)**.
- not-finitely-generated-homology row × all eight: **Y_D(G_∞)**.
- semiregular row × all eight: **Y_D(S¹)** (or Y_D(G_∞)).
- closed-retracts row: **open**. Attempt: if A is a non-closed retract with retraction r and p ∈ cl A ∖ A,
  then p and r(p) have no disjoint neighbourhoods (otherwise U ∩ r⁻¹(V) is a neighbourhood of p meeting A at
  some a = r(a) ∈ U ∩ V). In Y_D the inseparable pairs are pairs in D, and in Y_z (one absorbing point over
  a base edge of a triangle) pairs (z, b). Both kinds still admit non-closed retracts in natural
  realisations: in Y_D with two whiskers at a common point ending at d₁, d₂, folding the first whisker onto
  the second is a retraction whose image misses d₁ but contains D ∖ {d₁}; in the triangle with apex z
  absorbing the base, the set (left side) ∪ [0, ½) × {0} is a retract via a Tietze-extended map composed with
  the τ-continuous "loop" s ↦ point of the set, closing at z. No space with closed retracts was found; no
  impossibility either.

---

## §5 embedded-arc-connected + (not-cgwh | not-locally-hausdorff | not-sober) + (not-simply-connected | not-unique-path-class | not-contractible | not-bihomogeneous | not-gdelta-diagonal): **space Y_{D,z}(S¹)** (ZFC)

All fifteen combinations hold in Y_{D,z}(S¹) by §4: connected by embedded arcs; not CGWH, not locally
Hausdorff, not sober (D); not simply connected, not unique-path-class, not contractible (retract S¹); not
bihomogeneous (non-first-countable points D ∪ {z} versus first countable points of S¹); no G_δ-diagonal (z).
Without the G_δ-diagonal column, Y_D(S¹) already suffices.

---

## §3 rothberger + not-strategically-rothberger: **open in ZFC (consistent)**

What is proved:
- Theorem G (round 1, checked): an uncountable strategically Rothberger space has a non-G_δ point. So any
  uncountable Rothberger space with G_δ points is a witness.
- Under CH the recorded `special-luzin-set` (Rothberger, metrizable, uncountable) is a witness.
- Without CH, a case split partly works: every set of reals of size < cov(M) is Rothberger (Baire category:
  for each x the selections covering x infinitely often form a comeagre set; intersect fewer than cov(M) of
  them). So if ℵ₁ < cov(M), any subset of ℝ of size ℵ₁ is a witness. This leaves the case cov(M) = ℵ₁
  without CH (e.g. Laver's model, where by the literature every Rothberger set of reals is countable, so a
  non-metrizable witness would be needed there).
- Moore's ZFC L-space would settle it in ZFC given the cited statement "every continuous metrizable image of
  a subspace is countable" (Scheepers–Tall), which is not proved here.
- Attempts at ZFC non-regular witnesses (co-small topologies from σ-ideals, ordinal topologies, Lindelöf
  P-spaces of the form (α+1)_δ) fail: σ-ideal co-small topologies have no G_δ points and are strategically
  Rothberger; the ordinal examples tried are strategically Rothberger.

Verdict: open (a ZFC witness or a consistency proof that every Rothberger space is strategically Rothberger
would settle it; the latter is false under CH).

---

## Ledger

```json
[
  {"literals": {"arc-connected": true, "rothberger": true, "weak-hausdorff": true, "nondegenerate": true},
   "verdict": "impossible", "statement": "An arc connected Rothberger weak Hausdorff space has at most one point (injective paths are closed embeddings; closed subspaces of Rothberger spaces are Rothberger; [0,1] is not).", "confidence": "high"},
  {"literals": {"embedded-arc-connected": true, "t1": false},
   "verdict": "impossible", "statement": "A space connected by embedded arcs is T1: two distinct points lie in a Hausdorff arc.", "confidence": "high"},
  {"literals": {"embedded-arc-connected": true, "arc-connected": true, "path-connected": true, "connected": true, "rothberger": true, "strategically-rothberger": true, "menger": true, "lindelof": true, "sigma-compact": true, "hemicompact": true, "compact": false, "separable": true, "t1": true, "t2": false, "r1": false, "regular": false, "kc-space": false, "weak-hausdorff": false, "cgwh": false, "locally-hausdorff": false, "first-countable": false, "extremally-disconnected": false, "embeds-in-w-group": false, "has-nontrivial-convergent-sequence": true, "nondegenerate": true, "at-least-three-points": true, "finite": false},
   "verdict": "space", "statement": "A_infinity: the infinite simplex (weak topology) in which every neighbourhood of the n-th vertex contains all but finitely many points of the previous face.", "confidence": "high"},
  {"literals": {"arc-connected": true, "locally-countable": true, "nondegenerate": true},
   "verdict": "impossible", "statement": "An arc connected space with a point having a countable neighbourhood has at most one point.", "confidence": "high"},
  {"literals": {"arc-connected": true, "locally-countable": true, "unique-path-class": false},
   "verdict": "impossible", "statement": "Follows: such a space has at most one point.", "confidence": "high"},
  {"literals": {"arc-connected": true, "locally-countable": true, "finite-homeomorphism-group": false},
   "verdict": "impossible", "statement": "Follows: such a space has at most one point.", "confidence": "high"},
  {"literals": {"arc-connected": true, "locally-countable": true, "countable-homeomorphism-group": false},
   "verdict": "impossible", "statement": "Follows: such a space has at most one point.", "confidence": "high"},
  {"literals": {"arc-connected": true, "locally-countable": true, "abelian-homeomorphism-group": false},
   "verdict": "impossible", "statement": "Follows: such a space has at most one point.", "confidence": "high"},
  {"literals": {"arc-connected": true, "locally-arc-connected": true, "path-connected": true, "embedded-arc-connected": false, "rothberger": true, "strategically-rothberger": true, "hemicompact": false, "sigma-compact": false, "k-omega-1-space": false, "sigma-locally-compact": false, "weakly-locally-compact": false, "t1": true, "t2": false, "hyperconnected": true},
   "verdict": "space", "statement": "X_l: the Hilbert space l^2 whose nonempty open sets are the norm-open sets with countable complement.", "confidence": "high"},
  {"literals": {"arc-connected": true, "locally-arc-connected": true, "embedded-arc-connected": false, "locally-embedded-arc-connected": false, "semi-hausdorff": true, "t1": true, "t2": false},
   "verdict": "space", "statement": "X_q: [-1,1] where each m_n = 2*3^-n is made to absorb a right tail (p_n, p_n + delta) at p_n = 3^-n.", "confidence": "high"},
  {"literals": {"embedded-arc-connected": true, "semiregular": true, "acyclic": false, "simply-connected": false, "unique-path-class": false, "contractible": false, "bihomogeneous": false, "first-countable": false, "t1": true, "t2": false, "r1": false, "k1-hausdorff": false, "k2-hausdorff": false, "kc-space": false, "locally-hausdorff": false, "sober": false, "weak-hausdorff": false, "cgwh": false},
   "verdict": "space", "statement": "Y_D(S^1): circle wedge half-plane, with a closed discrete sequence D in the half-plane carrying the cofinite cluster condition (open sets meeting D contain all but finitely many of D).", "confidence": "high"},
  {"literals": {"embedded-arc-connected": true, "semiregular": true, "finitely-generated-homology": false, "acyclic": false, "bihomogeneous": false, "t1": true, "t2": false, "r1": false, "k1-hausdorff": false, "k2-hausdorff": false, "kc-space": false, "locally-hausdorff": false, "sober": false, "weak-hausdorff": false, "cgwh": false},
   "verdict": "space", "statement": "Y_D(G_infinity): as Y_D(S^1) with the circle replaced by the line with a circle tangent at every integer.", "confidence": "high"},
  {"literals": {"embedded-arc-connected": true, "acyclic": false, "simply-connected": false, "unique-path-class": false, "contractible": false, "bihomogeneous": false, "gdelta-diagonal": false, "gdelta-points": false, "first-countable": false, "t1": true, "t2": false, "r1": false, "k1-hausdorff": false, "k2-hausdorff": false, "kc-space": false, "locally-hausdorff": false, "sober": false, "weak-hausdorff": false, "cgwh": false},
   "verdict": "space", "statement": "Y_{D,z}(S^1): Y_D(S^1) with in addition a point z of the half-plane whose neighbourhoods contain all but finitely many points of a boundary segment B.", "confidence": "high"},
  {"literals": {"embedded-arc-connected": true, "closed-retracts": true, "t2": false},
   "verdict": "open", "statement": "No witness or proof found; Y_D (with whiskers) and the absorbing triangle both have non-closed retracts.", "confidence": "low"},
  {"literals": {"rothberger": true, "strategically-rothberger": false},
   "verdict": "open", "statement": "Consistent (CH: special Luzin set; also any set of reals of size aleph_1 < cov(M)); a ZFC witness is not proved here (Moore's L-space would do, given an unproved cited property).", "confidence": "medium"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
