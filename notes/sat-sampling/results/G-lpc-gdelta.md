# Cluster G: limit point compact / G_delta-diagonal / tightness / spread

All arguments are ZFC and use no separation axioms beyond those stated. Notation: `I2` is the
two-point indiscrete space (`indiscrete-pair`); for a space Y, `I2 × Y` is the product, whose open
sets are exactly the sets `I2 × W` with W open in Y. Write π for the projection onto Y.

## G1. limit-point-compact + not pseudocompact + third  (SPACES: I2 × Niemytzki, I2 × Arens–Fort)

**Lemma (doubling).** For every space Y, P = I2 × Y is limit point compact. Moreover P has each of
pseudocompact, normal, collectionwise normal, completely normal, pseudonormal, first countable,
Fréchet–Urysohn, radial, W-space, weakly first countable, well-based, homogeneous, open orbits,
σ-locally finite base, σ-locally finite k-network only if Y has it. (P is not T1 when Y ≠ ∅.)

*Proof.* LPC: if A ⊆ P is nonempty and (i,y) ∈ A, then every neighbourhood of (1−i,y) contains
(i,y) ≠ (1−i,y), so (1−i,y) is an accumulation point of A.
- Pseudocompact: if f : Y → ℝ is continuous and unbounded, f∘π is continuous and unbounded on P.
- Normal, collectionwise normal, pseudonormal: the closed sets of P are exactly the sets I2 × F with F
  closed in Y, and the open sets are the I2 × W. A family (F_i) of closed sets of Y is discrete iff
  (I2 × F_i) is, F is countable iff I2 × F is, and disjoint open I2 × W_i give disjoint W_i. So each
  separation statement in Y follows from the corresponding one in P.
- Y is homeomorphic to the subspace {0} × Y of P (its open sets are ({0}×Y) ∩ (I2×W)). First
  countable, Fréchet–Urysohn, radial, W-space, well-based, completely normal, σ-locally finite base
  and σ-locally finite k-network are hereditary (traces of a nbhd base / of a winning strategy's moves
  / of a σ-locally finite family / of a k-network work in a subspace: if K ⊆ U ∩ Z with K compact, U
  open in X, a finite F ⊆ 𝒩 with K ⊆ ⋃F ⊆ U gives K ⊆ ⋃(F∩Z) ⊆ U∩Z; traces of a locally finite
  family are locally finite), so they pass from P to Y.
- Weakly first countable (not hereditary in general): given V_n(p) for P, put
  V_n(y) = π(V_n(0,y)) ∪ π(V_n(1,y)); this is decreasing and contains y. If W ⊆ Y is open, I2×W is open,
  so some n_0, n_1 give V_{n_i}(i,y) ⊆ I2×W, and with n = max, V_n(y) ⊆ W. Conversely if every y ∈ W
  has V_n(y) ⊆ W, then V_n(i,y) ⊆ I2×W for i = 0,1, so I2×W is open in P and W is open in Y.
- Homogeneous, open orbits: a homeomorphism h of P preserves the relation "p and q have the same
  neighbourhoods", whose classes are the fibres I2×{y}, so h induces a bijection ĥ of Y with
  π∘h = ĥ∘π; since π is open, continuous and surjective, ĥ is a homeomorphism. Conversely every
  g ∈ Homeo(Y) lifts to id×g, and swapping the two points of one fibre is a homeomorphism of P. Hence
  the orbit of p in P is π^{-1}(orbit of π(p)), so P is homogeneous iff Y is, and P has open orbits
  iff Y has (π^{-1}(O) is open iff O is). ∎

Choose Y not pseudocompact and failing the third property:
- **Y = Niemytzki plane** (`niemytzki-plane`; recorded: not pseudocompact, not normal, not
  collectionwise normal, not completely normal, not pseudonormal, not homogeneous, no open orbits, no
  σ-locally finite base, no σ-locally finite k-network). So **I2 × Niemytzki** is LPC, not
  pseudocompact, not T1, and not normal / not CWN / not completely normal / not homogeneous / no open
  orbits / no σ-LF base / no σ-LF k-network / not pseudonormal.
- **Y = Arens–Fort space** (`arens-fort-space`; recorded: not pseudocompact, not first countable, not
  Fréchet–Urysohn, not radial, not W, not weakly first countable, not well-based, not sequential). So
  **I2 × Arens–Fort** is LPC, not pseudocompact and fails first countable / Fréchet / radial / W /
  weakly first countable / well-based.

This settles all 13 thirds of the first line. (I2 × Y is an instance of the `product` operator with
`indiscrete-pair`; neither product is recorded.)

## G6. not pseudocompact + not T1 + (not normal | not pseudonormal)  (SPACE: I2 × Niemytzki)

By the lemma above (pseudonormal transfers too; and not-pseudonormal implies not-normal): I2 ×
Niemytzki is not T1, not pseudocompact, not pseudonormal, not normal. Niemytzki fails pseudonormality
because the countable closed set (ℚ×{0}) and the closed set (ℝ∖ℚ)×{0} cannot be separated (the
standard Baire-category argument; recorded as `pseudonormal: false`).

## G7. compact + not sequentially compact + not T1  (SPACE: I2 × βℕ)

P = I2 × βℕ (`stone-cech-naturals`, recorded compact, not sequentially compact). P is compact (its
open covers are {I2×W} with {W} an open cover of βℕ). The sequence (0,n) has no convergent
subsequence, since (0,n_k) → (i,y) iff n_k → y in βℕ. P is not T1. (βℕ ⊕ I2 works equally: compact,
not T1, and sequential compactness passes to the closed subspace βℕ.)

## G2. G_δ-diagonal + not strongly KC + third  (IMPOSSIBLE)

**Theorem (Chaber).** Every countably compact space with a G_δ-diagonal is compact. No separation axiom
is needed.

*Proof.* Let Δ = ⋂ W_n, W_n open in X×X, and put G_n = {U open : U×U ⊆ W_n}, an open cover (each (x,x)
has a box U×U ⊆ W_n). Then ⋂_n st(x,G_n) = {x}: if y ∈ st(x,G_n) for all n then (x,y) ∈ W_n for all n.
Suppose X is countably compact but not compact. By Zorn (a union of a chain of open covers with no
finite subcover has none) take a maximal open cover 𝓜 with no finite subcover: adding any open set
U ∉ 𝓜 creates a finite subcover. 𝓜 has no countable subcover (countable compactness).
(a) For each x there is n(x) with st(x,G_{n(x)}) ∈ 𝓜. Otherwise for each n there is a finite
W_n ⊆ 𝓜 with st(x,G_n) ∪ ⋃W_n = X; every y ≠ x lies outside some st(x,G_n), hence in ⋃W_n; with one
M ∈ 𝓜 containing x, {M} ∪ ⋃_n W_n is a countable subcover. Contradiction.
(b) Let Y_n = {x : n(x) = n}; each Y_n is covered by finitely many members of 𝓜. If
st(Y_n,G_n) ∈ 𝓜 this is clear. Otherwise there is a finite 𝒮 ⊆ 𝓜 with X = st(Y_n,G_n) ∪ ⋃𝒮. Let
F = X ∖ ⋃𝒮 (closed, so countably compact). Choose x_0, x_1, … in Y_n ∩ F with
x_k ∉ st({x_0,…,x_{k−1}}, G_n). If this never stopped, the x_k would be distinct and have a cluster
point z ∈ F; z lies in some O ∈ G_n, which contains two of them, x_i and x_k with i < k, giving
x_k ∈ st(x_i,G_n): contradiction. So it stops: Y_n ∩ F ⊆ ⋃_{i≤m} st(x_i,G_n), and each st(x_i,G_n) ∈ 𝓜
since x_i ∈ Y_n. With 𝒮 this covers Y_n.
By (b), X = ⋃ Y_n is covered by countably many members of 𝓜: contradiction. ∎

(Proof as in Vural, arXiv:1611.06268, Thm 2.1 with κ = ω; checked line by line here.)

**Corollary.** A Hausdorff space with a G_δ-diagonal is strongly KC. (A countably compact subspace C has
the G_δ-diagonal Δ_C = Δ_X ∩ C², so C is compact, hence closed in the Hausdorff space.)

**Each third forces Hausdorff**, given that a G_δ-diagonal forces T1 (for x ≠ y, some n has (x,y) ∉ W_n;
a box U×U ⊆ W_n around (x,x) has y ∉ U):
- tychonoff-space: T2 by definition. completely-regular + T1 ⇒ T2 (separate x from the closed {y} by f).
- normal + T1 ⇒ T2; collectionwise-normal ⇒ normal (two-member discrete family); completely-normal ⇒
  normal.
- fully-normal ⇒ T2: cover {X∖{x}, X∖{y}}, star refinement 𝒱; members V ∋ x, V' ∋ y; a common
  point z would give st(z,𝒱) ⊇ V∪V' ∋ x,y inside one member of the cover. So V ∩ V' = ∅.
- cech-complete is defined for Tychonoff spaces. dieudonne-complete ⇒ uniformizable ⇒ completely
  regular, + T1 ⇒ T2.
- weakly-infinite-dimensional + T1 ⇒ T2: a partition L between the closed sets {x},{y} gives
  X∖L = U ⊔ V, U ∋ x, V ∋ y disjoint open.
- k-omega-3-space ⇒ T2 (indeed the standard k_ω argument): given x,y ∈ K_m (K_n increasing compact
  Hausdorff, covering), choose U_m, V_m open in K_m with disjoint K_m-closures; inductively, K_n is
  closed in K_{n+1}, so by normality of K_{n+1} pick W ⊇ cl U_n, W' ⊇ cl V_n open in K_{n+1} with
  disjoint closures and put U_{n+1} = W ∖ (K_n ∖ U_n), V_{n+1} likewise; these are open in K_{n+1},
  meet K_n in U_n, V_n, and have disjoint closures. U = ⋃U_n has U ∩ K_n = U_n open in K_n, so U is
  open; likewise V; U ∩ V = ∅.

So all ten are impossible; minimal impossible combination: **gdelta-diagonal + t2 + not strongly-kc**.
(The 45 recorded G_δ-diagonal spaces that are not strongly KC are all T1 but not T2, e.g.
`cofinite-naturals`, consistent with this.)

## G4. not countable tightness + G_δ-diagonal + (cgwh | k2 | k3)  (IMPOSSIBLE)

**Theorem.** A k₂-space with a G_δ-diagonal is sequential, hence has countable tightness. Since
k3 ⇒ k2 (the k3 test uses only inclusions of compact Hausdorff subspaces, so its hypothesis is weaker)
and cgwh ⇒ k2 by definition, all three are impossible.

*Proof.* Let Δ_X = ⋂ O_n and let f : K → X be continuous with K compact Hausdorff. E_n = (f×f)^{-1}(O_n)
is an open nbhd of Δ_K. *Claim:* there is a continuous pseudometric d_n on K with
{(a,b): d_n(a,b) < 1} ⊆ E_n. Indeed K² ∖ E_n is compact; for each (a,b) in it, a ≠ b, Urysohn gives
φ : K → [0,1] with φ(a)=0, φ(b)=1, and {|φ(s)−φ(t)| > 1/2} is an open nbhd of (a,b); finitely many
φ_1,…,φ_r cover K²∖E_n; take d_n(s,t) = 2·max_i |φ_i(s)−φ_i(t)|. Put d = Σ 2^{-n} min(d_n,1), a
continuous pseudometric; d(a,b)=0 ⇒ (a,b) ∈ ⋂E_n ⇒ f(a)=f(b). Let q : K → K_d be the metric
quotient (K_d compact metric); q is a closed continuous surjection, so a quotient map, and f = g∘q
with g : K_d → X continuous. Now let A ⊆ X be sequentially closed. g^{-1}(A) is sequentially closed
in the metric space K_d (if t_k → t with g(t_k) ∈ A then g(t_k) → g(t), so g(t) ∈ A), hence closed,
so f^{-1}(A) = q^{-1}(g^{-1}(A)) is closed. By k₂, A is closed: X is sequential.
Sequential ⇒ countable tightness: for A ⊆ X, B = ⋃{cl C : C ⊆ A countable} is sequentially closed
(b_n ∈ cl C_n, b_n → b gives b ∈ cl ⋃C_n), hence closed, so cl A ⊆ B. ∎

Minimal impossible combination: **gdelta-diagonal + k2-space + not sequential**.

## G3 and G5. σ-locally compact / hemicompact + not pseudocompact + …  (SPACE: βℕ × ℕ)

Z = βℕ × ℕ (ℕ discrete), i.e. countably many disjoint clopen copies of βℕ.
- σ-compact and weakly locally compact (each βℕ×{n} is a compact open set), so σ-locally compact;
  hemicompact: a compact C meets only finitely many of the disjoint open slices, so
  C ⊆ βℕ×{0,…,n}.
- not pseudocompact (projection to ℕ ⊂ ℝ unbounded); not limit point compact ({(0,n)} is infinite
  closed discrete).
- `stone-cech-naturals` is recorded not first countable, not Fréchet–Urysohn, not sequential, not
  radial, not W, not countable tightness. All of these pass to clopen subspaces (open for the local
  ones; sequential is closed-hereditary), so Z fails all six.
This covers every third of lines G3 (not-first-countable, not-frechet-urysohn, not-sequential,
not-radial, not-w-space) and G5 (not-limit-point-compact, not-pseudocompact). ([0,ω₁] × ℕ covers all
but not-radial.)

## G8. countable spread + (σ-LF network | locally countable) + (not separable | not HS)  (IMPOSSIBLE)

**Theorem A.** In a space of countable spread every locally finite family of nonempty sets is
countable; hence countable spread + σ-locally finite network ⇒ countable network ⇒ hereditarily
separable (traces of a countable network are a countable network of the subspace; choosing a point in
each member gives a dense set). No separation axiom.

*Proof.* Let {F_α : α < ω₁} be distinct nonempty members of a locally finite family; pick x_α ∈ F_α
and an open W_α ∋ x_α meeting F_β only for β in a finite set f(α) ∪ {α}. By the Δ-system lemma there
is an uncountable A with f(α) = R ⊔ r_α (r_α pairwise disjoint); shrink A to miss the finite R.
Choose α_ξ ∈ A (ξ < ω₁) recursively with α_ξ ∉ ⋃_{η<ξ} f(α_η) ∪ {α_η} and r_{α_ξ} ∩ {α_η : η<ξ} = ∅;
the second excludes only countably many α (each α_η lies in at most one r_α). Then for ξ ≠ η,
α_η ∉ f(α_ξ), so W_{α_ξ} contains no x_{α_η} (and the x_{α_ξ} are distinct): {x_{α_ξ}} is an
uncountable discrete subspace. ∎

**Theorem B.** Countable spread + locally countable ⇒ hereditarily separable (so separable).

*Proof.* If not, pick a non-separable subspace Y and recursively y_α ∈ Y ∖ cl{y_β : β<α} (α<ω₁);
Z = {y_α} is left-separated. Each y_α has a countable open-in-Z set V_α ∋ y_α, which we shrink to
avoid the Z-closed set {y_β : β<α}; so f(α) = {β : y_β ∈ V_α} ∖ {α} is a countable subset of (α,ω₁).
Choose α_ξ > sup ⋃_{η<ξ} f(α_η). For η<ξ, α_ξ ∉ f(α_η) and α_η < α_ξ so α_η ∉ f(α_ξ); thus
{y_{α_ξ}} is an uncountable discrete subspace. ∎

Minimal impossible combinations: **countable-spread + sigma-locally-finite-network + not
hereditarily-separable** and **countable-spread + locally-countable + not hereditarily-separable**
(not-separable is weaker and follows).

## G9. ccc + not countable spread + hereditarily paracompact  (IMPOSSIBLE)

**Lemma.** In a ccc space every locally finite family 𝒰 of nonempty open sets is countable. (Take a
maximal disjoint family 𝒱 of nonempty open sets each meeting only finitely many members of 𝒰;
𝒱 is countable, ⋃𝒱 is dense since every point has such a neighbourhood, so each U ∈ 𝒰 meets some
V ∈ 𝒱, and each V meets finitely many U.)

**Theorem.** If X is ccc and every open subspace of X is paracompact, X has countable spread.
*Proof.* Let D = {d_α} be discrete with open O_α ∋ d_α, O_α ∩ D = {d_α}; Y = ⋃O_α is open, so
ccc and paracompact. A locally finite open refinement 𝒱 of {O_α} has, for each α, a member
V_α ∋ d_α; V_α ⊆ O_β forces β = α, so the V_α are distinct. By the lemma D is countable. ∎

## G10. strongly paracompact + not ultraparacompact + (not LRC | not WLC)  (DATA GAP: Knaster–Kuratowski fan)

**Theorem 1 (Smirnov).** Every Lindelöf completely regular space (in particular every separable
metrizable space; every regular Lindelöf space is normal, so also those) is strongly paracompact.
*Proof.* Let 𝒰 be an open cover. For x ∈ U ∈ 𝒰 take continuous f : X → [0,1] with f = 1 on an open
V ∋ x and {f > 0} ⊆ U (for metric X: f = min(1, max(0, 2 − d(x,·)/r)) with B(x,2r) ⊆ U). By
Lindelöf take f_1, f_2, … with the V_n covering. Put ψ(x) = inf_n n/f_n(x) (n/0 = ∞). On V_m,
ψ ≤ m and terms with n > m exceed m, so ψ = min_{n≤m} n/f_n there: ψ is continuous, ψ ≥ 1. If
ψ(x) < c then f_n(x) > 0 for some n < c. Let L_j = ψ^{-1}((j−1, j+1)), j ≥ 1. Then
𝒲 = {L_j ∩ {f_n>0} : 1 ≤ n ≤ j} is an open cover (x ∈ L_j has ψ(x) < j+1) refining 𝒰, and a member
with index j meets only members with index j−1, j, j+1, finitely many: star-finite. ∎

**Theorem 2.** A connected space with an open cover none of whose members is X (e.g. a connected
T1 space with ≥ 2 points) is not ultraparacompact: a pairwise disjoint open refinement covering X
consists of clopen sets, so its nonempty member is X, inside a proper member of the cover.

**Spaces.** `knaster-kuratowski-fan` is recorded metrizable, Lindelöf, connected, T2, not weakly
locally compact and not locally relatively compact, with strongly-paracompact and ultraparacompact
unknown. By Theorems 1–2 it is strongly paracompact and not ultraparacompact: both thirds. The same
applies to every other recorded space with connected + metrizable + Lindelöf + not WLC (about 20, all
with both values unknown; e.g. `infinite-broom`, `nested-angles`, `bernstein-connected-set`,
`miller-biconnected-set`, `infinite-cage`, `erdos-star`). Theorem 2 also gives `circle`: not ultraparacompact
(recorded strongly paracompact).

## G11a. go-space + not linearly-orderable  (DATA GAP: Sorgenfrey line)

`sorgenfrey-line` is recorded GO-space, separable, G_δ-diagonal; linearly-orderable unknown.

**Theorem.** If (X,<) is a separable linearly ordered space with a G_δ-diagonal and no isolated
points, the set of points
that are limits from both sides is co-countable and is second countable as a subspace.
*Proof.* Jumps are pairs a < x with nothing between. (i) As in G2 take covers G_n with ⋂st(x,G_n) =
{x} and replace G_n by its convex open members contained in members of G_n (still a cover; stars
shrink); D is a countable dense set. For a jump (a,x), a is not the minimum (else {a} = [a,x) is
open) and is a left limit; choose n with x ∉ st(a,G_n), C ∈ G_n with a ∈ C (C ⊆ (←,a] by convexity,
as x ∉ C) and d ∈ D ∩ C with d < a (C ∩ (←,a) is a nonempty open set). If there were uncountably many
jumps, two, (a,x) and (a',x') with a < a', share (n,d); then d < a < x ≤ a' with d, a' ∈ C', so
a, x ∈ C' ∈ G_n, contradicting x ∉ st(a,G_n). So jumps are countable. (ii) A point that is not a left
limit is the minimum or the top of a jump; similarly on the right. So all but countably many points
are two-sided. (iii) For a two-sided x and basic a < x < b, the open sets (a,x) and (x,b) are
nonempty, so contain d, e ∈ D, and x ∈ (d,e) ⊆ (a,b). Thus {(d,e) : d,e ∈ D} gives a countable base
of the subspace of two-sided points. ∎

**Corollary.** The Sorgenfrey line is not linearly orderable. It is separable with a G_δ-diagonal
(the Euclidean diagonal is a closed, hence G_δ, subset of ℝ² and the Sorgenfrey square is finer), but
no uncountable subspace Y is second countable: in a base ℬ of Y pick B_y ∈ ℬ with y ∈ B_y ⊆ [y,∞);
then y = min B_y, so y ↦ B_y is injective.
(Michael line: not linearly orderable by Lutzer's theorem, LOTS + G_δ-diagonal ⇒ metrizable; not
proved here.)

## G11b. not go-space + k3-space  (DATA GAP: circle)

**Theorem.** In a GO-space (X,<), for every b the rays {x < b} and {x > b} are open. (Given x < b,
the open set X∖{b} (T1) contains a convex neighbourhood V of x; V contains no y > b, else b ∈ V.)
So if b is neither the least nor the greatest point, X∖{b} is disconnected. Hence a connected space
with ≥ 3 points in which no point disconnects is not a GO-space.

`circle` (recorded compact Hausdorff, k3, go-space unknown): S¹∖{p} is an open arc, connected, so
the circle is not a GO-space; it is k3 (compact Hausdorff). Also: not linearly orderable (recorded).

```json
[
 {"literals": {"limit-point-compact": true, "pseudocompact": false, "t1": false, "normal": false, "collectionwise-normal": false, "completely-normal": false, "pseudonormal": false, "homogeneous": false, "open-orbits": false, "sigma-locally-finite-base": false, "sigma-locally-finite-k-network": false, "first-countable": true, "frechet-urysohn": true, "sequential": true}, "verdict": "space", "statement": "I2 x Niemytzki plane (product of the indiscrete pair with the Niemytzki plane)", "confidence": "high"},
 {"literals": {"limit-point-compact": true, "pseudocompact": false, "t1": false, "first-countable": false, "frechet-urysohn": false, "radial": false, "w-space": false, "weakly-first-countable": false, "well-based": false, "sequential": false}, "verdict": "space", "statement": "I2 x Arens-Fort space", "confidence": "high"},
 {"literals": {"compact": true, "sequentially-compact": false, "t1": false}, "verdict": "space", "statement": "I2 x beta-N (or beta-N sum indiscrete pair)", "confidence": "high"},
 {"literals": {"gdelta-diagonal": true, "t2": true, "strongly-kc": false}, "verdict": "impossible", "statement": "Chaber: countably compact + G_delta-diagonal implies compact, so Hausdorff + G_delta-diagonal implies strongly KC; each listed third (with T1 from the diagonal) implies T2", "confidence": "high"},
 {"literals": {"gdelta-diagonal": true, "k2-space": true, "sequential": false}, "verdict": "impossible", "statement": "A k2-space with a G_delta-diagonal is sequential (maps from compact Hausdorff spaces factor through compact metric spaces); covers k3 and CGWH and countable tightness", "confidence": "high"},
 {"literals": {"sigma-locally-compact": true, "hemicompact": true, "pseudocompact": false, "limit-point-compact": false, "first-countable": false, "frechet-urysohn": false, "sequential": false, "radial": false, "w-space": false, "countable-tightness": false}, "verdict": "space", "statement": "beta-N x discrete N", "confidence": "high"},
 {"literals": {"countable-spread": true, "sigma-locally-finite-network": true, "hereditarily-separable": false}, "verdict": "impossible", "statement": "Countable spread makes every locally finite family of nonempty sets countable, so a sigma-locally finite network is a countable network", "confidence": "high"},
 {"literals": {"countable-spread": true, "locally-countable": true, "hereditarily-separable": false}, "verdict": "impossible", "statement": "A locally countable space of countable spread is hereditarily separable (uncountable left-separated subspace yields uncountable discrete one)", "confidence": "high"},
 {"literals": {"countable-chain-condition": true, "hereditarily-paracompact": true, "countable-spread": false}, "verdict": "impossible", "statement": "ccc + every open subspace paracompact implies countable spread (locally finite open families in ccc spaces are countable)", "confidence": "high"},
 {"literals": {"strongly-paracompact": true, "ultraparacompact": false, "weakly-locally-compact": false, "locally-relatively-compact": false, "connected": true, "metrizable": true, "lindelof": true}, "verdict": "space", "statement": "Knaster-Kuratowski fan (recorded): strongly paracompact by Smirnov (Lindelof regular), not ultraparacompact since connected", "confidence": "high"},
 {"literals": {"go-space": true, "linearly-orderable": false, "separable": true, "gdelta-diagonal": true}, "verdict": "space", "statement": "Sorgenfrey line (recorded): not linearly orderable since a separable LOTS with G_delta-diagonal has a co-countable second-countable subspace", "confidence": "high"},
 {"literals": {"go-space": false, "k3-space": true, "compact": true, "t2": true, "connected": true}, "verdict": "space", "statement": "Circle (recorded): not a GO-space since no point disconnects it", "confidence": "high"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
