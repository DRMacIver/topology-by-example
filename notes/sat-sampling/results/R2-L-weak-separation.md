# R2-L: weak separation axioms between T1 and T2

Summary. Almost every combination in this cluster is realised by a space. Five constructions do most of
the work: the quadrant with two ends (Q), the walled quadrant (W), the column space (Y), the one-point
compactification of a Hilbert space or of a product of it (H\*), and products with an indiscrete space.
The cardinality < c + pseudonormal line is independent (it holds exactly when CH fails). Three combinations
stay open: semiregular + not sober + closed retracts, core-compact + not CGWH + closed retracts, and
lpc + US + not locally embedded-arc connected.

A side result: H\* = the one-point compactification of ℓ² is k₂-Hausdorff, locally path connected and
not Hausdorff. That answers the Round 1 open item "k2-hausdorff, locally-path-connected, not t2"
(`F-compact-open-basis.md`).

## General facts used (each proved here)

**F1 (products).** Let U be regular open in X. Then U × Y is regular open in X × Y, because
cl(U×Y) = cl U × Y and int(cl U × Y) = int cl U × Y. So a product of semi-Hausdorff spaces is
semi-Hausdorff: two distinct points differ in some coordinate, and a regular open set of that factor
pulls back. A product of semiregular spaces is semiregular, since finite products of regular open sets
form a base. If X fails any of KC, k₁-Hausdorff, KC-square, k₂-Hausdorff, locally Hausdorff, countable
tightness or G_δ-diagonal, then so does X × Y for every nonempty T₁ space Y. The reason is that
x ↦ (x, y₀) embeds X as a closed subspace X × {y₀}. For KC this works because a non-closed compact K
gives a non-closed compact K × {y₀}. Local Hausdorffness fails because a Hausdorff neighbourhood
U × V of (x, y₀) would give the Hausdorff neighbourhood U ≅ U × {y₀} of x. The other properties are
hereditary. If Y is not a k₂-space, then neither is X × Y, because X × Y contains the closed copy
{x₀} × Y of Y, and the k₂ property passes to closed subspaces (restrict the test maps to f⁻¹(F)). If Y
has no compact neighbourhood anywhere, then neither does X × Y, since projections are open and
continuous.

**F2 (indiscrete factor).** Let I be an indiscrete space with at least two points, and P = X × I. The open
sets of P are exactly the sets U × I, so the lattices of open sets and of closed sets of P and X are
isomorphic. Every subspace S ⊆ P carries the initial topology from π(S). Hence:

- P is never T₀, so it is not sober, not US, not weak Hausdorff, has no G_δ-diagonal (G_δ sets are
  saturated, the diagonal is not), and does not have closed retracts (X × {i₀} is a non-closed
  retract).
- P has exactly the following properties of X, because each is a statement about the open and closed
  set lattices or about subspaces: regular, R₁, semiregular, normal, completely normal, collectionwise
  normal, shrinking, paracompact, hereditarily paracompact, covering dimension, quasi-sober, G_δ-space.
  The same holds for weakly locally compact and nowhere locally compact (π is open and continuous, and
  K ⊆ P is compact exactly when π(K) is), for radial (a transfinite sequence converging in P projects
  to one in X), and for path connected and the homology and fundamental group (π is a homotopy
  equivalence, since every map into I is continuous).
- If I is uncountable, every nonempty closed set of P is uncountable. So P is pseudonormal for every X,
  vacuously. P is R₀ whenever X is T₁.

**F3.** A space with two topologically indistinguishable points a ≠ b does not have closed retracts.
The map fixing everything except a ↦ b is continuous and idempotent, and a lies in the closure of its
image. This is the recorded `closed-retracts-implies-t1` in another form.

**F4 (Hausdorff points).** Let ρ be a retraction of X onto R. If z ∈ cl R \ R, then z has no
neighbourhood disjoint from a neighbourhood of ρ(z). Proof: if N_z and N_w are disjoint neighbourhoods,
with w = ρ(z), then ρ⁻¹(N_w) ∩ N_z is a neighbourhood of z. It meets R at some q, and q = ρ(q) ∈ N_w ∩ N_z,
which is impossible.

---

## The spaces

### Q: the quadrant with two ends

Let A = [0,∞)² with its Euclidean topology, and Q = A ∪ {c, r}. U ⊆ Q is open when U ∩ A is open
in A, U ⊇ {x > N} for some N if c ∈ U, and U ⊇ {y > N} for some N if r ∈ U. The sets
U_N = {c} ∪ {x > N} and V_N = {r} ∪ {y > N} form countable bases at c and at r.

- **T₁, first countable.** Each plane point p is Hausdorff-separated from c (a bounded ball and U_N
  with N > p.x + 1), from r, and from the other plane points. c and r are not separated, since
  U_N ∩ V_M ≠ ∅.
- **Semiregular, hence semi-Hausdorff.** Euclidean balls are regular open, because a bounded set does
  not have c or r in its closure. cl U_N = {x ≥ N} ∪ {c, r}. Its interior does not contain r (V_M
  contains points with x < N), so int cl U_N = U_N. The same holds for V_N.
- **Not US.** The points d_k = (k, k) converge to both c and r. So Q is not KC, and not k₂-Hausdorff:
  f, g : ω+1 → Q with f(k) = g(k) = d_k, f(ω) = c, g(ω) = r have the non-closed coincidence set ω.
  It is not k₁-Hausdorff and has no KC square: {d_k} ∪ {c, r} is compact and not Hausdorff.
- **Locally Hausdorff.** U_N is a Hausdorff neighbourhood of c.
- **Embedded-arc connected.** Two plane points are joined by a segment. A plane point p is joined to c
  by the horizontal ray from p together with c, which is a closed subspace homeomorphic to [0,1]. The
  points c and r are joined by the x-axis, the y-axis and the two ends. In that subspace c has the
  neighbourhoods {c} ∪ (x-axis ∩ {x > N}), and no point of the y-axis is near c, so the subspace is an
  arc.
- **Contractible.** For s ≥ 1 and p ∈ A, let m = max(p.x, p.y) and λ = min(1, (s/m)²), and put
  ψ_s(p) = (s,s) + λ(p − (s,s)). Then ψ_s(p) ∈ A, ψ_s(p) = p when m ≤ s, and
  |ψ_s(p) − (s,s)| ≤ (s/m)²(√2 m + √2 s) → 0 as m → ∞, uniformly for s in a bounded range. Define
  H : Q × [0,1] → Q by H(z,0) = z, H(p,t) = ψ_{1/t}(p) and H(c,t) = H(r,t) = (1/t, 1/t) for t > 0.
  Continuity:
  - at plane points with t > 0, ψ is jointly continuous;
  - at (p,0), H is the identity near p once 1/t > |p| + 1;
  - at (c,t₀) with t₀ > 0, the bound above gives continuity;
  - at (c,0), the x-coordinate of ψ_s(q) is at least min(s, q.x), so H maps
    (U_N × [0, 1/N)) into U_N; the case of r is symmetric.

  So H is a homotopy from the identity to H₁, a map into the convex set A. The straight-line
  contraction of A then finishes. Hence Q is contractible. So it is acyclic, rationally acyclic, has
  finitely generated homology, and is weakly locally contractible and weakly locally simply connected
  (Q itself is the neighbourhood).
- **Fails closed retracts.** ρ(x, y) = (m, m) with m = max(x, y), and ρ(c) = ρ(r) = r, retracts Q onto
  the non-closed set diagonal ∪ {r}.
- **Sober.** Any irreducible closed set with two points would contain two Hausdorff-separated points,
  or the pair {c, r}, whose traces U_N ∩ {c, r} = {c} and V_N ∩ {c, r} = {r} are disjoint.
- Also: |Q| = c, path connected, connected.

### W: the walled quadrant

Let A = [0,∞)². The vertical walls are V = ⋃_m [m, m+½] × [0,∞) and the horizontal walls are
H = ⋃_n [0,∞) × [n, n+½], with m, n ∈ ℕ. Put W = A ∪ {c, r}. The neighbourhood bases are
U_N = {c} ∪ ({x > N} \ V) and V_N = {r} ∪ ({y > N} \ H) for integers N, and plane points keep their
Euclidean neighbourhoods. These are bases of a topology because the walls are closed. Write
S_m = (m+½, m+1) × [0,∞) for the open vertical strips and T_n = [0,∞) × (n+½, n+1) for the open
horizontal strips. Then U_N \ {c} = ⋃_{m≥N} S_m and V_N \ {r} = ⋃_{n≥N} T_n.

- **T₁.** Plane points are Hausdorff-separated from every other point, as in Q.
- **Semiregular, hence semi-Hausdorff.** cl U_N consists of the closed strips [m+½, m+1] × [0,∞)
  for m ≥ N, together with c and r (r lies in it because the open squares S_m ∩ T_n meet both).
  Its interior is U_N: the edges of the strips touch wall interiors, and V_M contains points inside the
  walls, so r is not interior. Bounded balls are regular open.
- **Not US.** The points (m + ¾, m + ¾) converge to c and to r. Hence W is also not KC, not
  k₁-Hausdorff, has no KC square and is not k₂-Hausdorff (as for Q).
- **Closed retracts.** Let ρ retract W onto R, and suppose z ∈ cl R \ R. By F4, z is not a plane
  point, and ρ(z) is not a plane point. Say z = c, so ρ(c) = r, and r ∈ R. Fix an integer M. By
  continuity at c, there is an integer N with ρ(U_N) ⊆ V_M. Since c ∈ cl R \ R, some plane point
  q ∈ R lies in U_N, so q ∈ S_m for some m ≥ N. Also q = ρ(q) ∈ V_M \ {r}, so q ∈ T_n for some n.
  The set ρ⁻¹(T_n) ∩ S_m is open, and it is closed in S_m: in X, cl T_n is the closed strip together
  with c, and its intersection with V_M is T_n, because the edge lines y = n+½ and y = n+1 lie in H and
  c ∉ V_M. Since S_m is connected, ρ(S_m) ⊆ T_n. But ρ(r) = r, so ρ(V_{M'}) ⊆ V_{n+2} for some M'.
  The strip S_m meets V_{M'}, and V_{n+2} ∩ T_n = ∅, a contradiction. The case z = r is symmetric.
  So every retract is closed.
- **Not path connected.** A path leaving r would, just after its last visit to r, run inside one
  component T_n of V_M \ {r} while converging to r. That is impossible, so r is a path component on
  its own. This is why Q, not W, is used for the homology combinations.

### Z: two-ended quadrants on a spine (not locally Hausdorff)

Take the arc B = [0,1] and copies Q_k of Q, k ≥ 1, and glue the origin of Q_k to the point 1/k ∈ B.
A set U is open when its traces on B and on every Q_k are open there, and, if 0 ∈ U, it contains
[0, ε) ∪ ⋃_{1/k < ε} Q_k for some ε > 0.

- **Hausdorff separations.** Every Q_k is closed, and B is closed. The point 0 is Hausdorff-separated
  from every other point: given a point of B or of Q_k, take ε < 1/k (and ε below the point, if it is
  in B).
- **Not locally Hausdorff.** Every neighbourhood of 0 contains the inseparable pair c_k, r_k for all
  large k.
- **Semi-Hausdorff.** For pairs that are Hausdorff-separated, int cl of one neighbourhood works. For
  the pairs (c_k, r_k), U_N of Q_k is regular open in Z, since its closure lies in Q_k \ {o_k}, which
  is open in Z.
- **Embedded-arc connected.** Concatenate finitely many closed arcs, namely arcs of the Q_k and pieces
  of B, which meet at their endpoints. A finite union of closed subspaces, each an arc, glued end to
  end, is an arc.

### Y: the column space (semiregular, US, not sober)

Let F be an uncountable set and D = F × ℕ, and put Y = F ∪ D. A set U is open when, if U ∩ F ≠ ∅,
then F \ U is countable and U contains a tail {b} × [n, ∞) of the column D_b for each b ∈ U ∩ F.
This is a topology. Points of D are isolated.

- **T₁, and F is a closed irreducible subspace without a generic point.** F carries the cocountable
  topology, so any two nonempty open subsets of F meet. Hence Y is **not sober**.
- **Semiregular.** A basic neighbourhood W of a is {a} ∪ (F \ C) together with column tails over
  (F \ C) ∪ {a}, for a countable set C. It is regular open: cl W = F ∪ (W ∩ D), and no c ∈ C is
  interior to it, because cl W misses D_c.
- **US.** Suppose x_n → a. Let C be the countable set of points of F, other than a, that occur as
  terms of the sequence or as indices of the columns of its terms. Then Y \ (C ∪ ⋃_{c ∈ C} D_c) is an
  open neighbourhood of a. So eventually x_n ∈ {a} ∪ D_a, and two distinct limits are impossible.
- **KC, hence weak Hausdorff and k₁-Hausdorff, with KC square.** Let K be compact. K ∩ F is a compact
  subset of the cocountable space F, so it is finite, say {a₁, …, a_k}. If K met some other column D_b
  infinitely, then deleting b from the neighbourhoods of the a_i would leave infinitely many isolated
  points of K uncovered. So all but finitely many points of K lie in the columns D_{a_i}. Then K is a
  finite union of convergent sequences with their limits and finitely many points, and it is closed:
  for b ∉ K ∩ F, delete from the neighbourhood of b the countably many indices met by K.
- **Not countably tight.** a ∈ cl(F \ {a}), but no countable subset of F \ {a} has a in its closure.
- **Fails closed retracts.** Map a ↦ w, (a, n) ↦ (w, n), and fix everything else. This retracts Y onto
  the non-closed set Y \ ({a} ∪ D_a).

### H\*: one-point compactifications of ℓ² and of ℓ² × S

**OPC facts (for Hausdorff X, with X\* = X ∪ {∞}).**

1. *X\* is US.* A sequence converging to x ∈ X lies, together with x, in a compact subset L of X, and
   X\* \ L is a neighbourhood of ∞ that the sequence eventually avoids.
2. *X\* is k₂-Hausdorff.* Let f, g : K → X\* with K compact Hausdorff, Z = {f = g}, and
   z ∈ cl Z \ Z. The case f(z), g(z) ∈ X is impossible, since X is Hausdorff and open in X\*. So say
   f(z) = ∞ and g(z) = y ∈ X. Take a closed neighbourhood N of z with g(N) ⊆ X. Then
   C = g(N ∩ cl Z) is compact in X, and f(Z ∩ N) = g(Z ∩ N) ⊆ C. But f⁻¹(X\* \ C) is a neighbourhood
   of z that misses Z ∩ N, contradicting z ∈ cl Z.
3. *If A ⊆ X is not closed but meets every compact set in a closed set, then A ∪ {∞} is compact and
   not closed.* So X\* is not KC when X is not a k-space.

**H\* = (ℓ²)\*.** It is compact, US and k₂-Hausdorff, and not Hausdorff (ℓ² is not locally compact), so
it is not k₁-Hausdorff and has no KC square. It is KC, because ℓ² is a k-space. It is **locally path
connected and locally arc connected, by embedded arcs**:

- Let C ⊆ ℓ² be compact and p ∉ C. The directions {(u − p)/|u − p| : u ∈ C} form a compact subset
  of the unit sphere, which is not compact, so some unit vector v avoids it. Then the ray
  {p + sv : s ≥ 0} misses C, and it converges to ∞. Together with ∞ the ray is an arc, embedded,
  because its trace on the complements of compact sets consists of tails of the ray.
- Two such rays either meet, in which case a broken segment inside their union joins the points, or
  they are disjoint, in which case ray ∪ {∞} ∪ ray is an arc. So {∞} ∪ (ℓ² \ C) is embedded-arc
  connected.

**H\*_S = (ℓ² × S)\*,** where S is the cocountable hedgehog. S consists of a centre p and spines
J_i ≅ (0,1] for i < ω₁, and the neighbourhoods of p are the sets
{p} ∪ ⋃_{i ∈ C} (0, ε_i) ∪ ⋃_{i ∉ C} J_i, with C countable and ε_i > 0.

- S is Hausdorff and locally path connected (these neighbourhoods are stars).
- S is not a k-space. The set E of the spine ends 1_i has p in its closure. Every compact set meets E
  finitely: if a compact set met E infinitely, then for a countably infinite set T of those spines,
  the neighbourhood with C = T and ε = ½, together with the spines, would be a cover with no finite
  subcover.
- So ℓ² × S is Hausdorff, locally path connected and not a k-space, witnessed by A = {0} × E: a
  compact set projects to a compact subset of S, which meets E finitely.
- The ray argument works within a slice ℓ² × {h}: the set C ∩ (ℓ² × {h}) is compact. So H\*_S is
  **US and not KC**, and it is **path connected, arc connected, locally path connected and locally arc
  connected**, all by embedded arcs.

### Indiscrete products and two small examples

- **P(X) = X × I₂**, where I₂ is the indiscrete pair, and **P_κ(X) = X × I_κ**, where I_κ is an
  indiscrete space of cardinality κ (see F2).
- **G↑.** Let G = ⊕_{α<ω₁} ℤ, with g > 0 when g is positive at the largest index of its support. This is
  an ordered abelian group in which every countable set is bounded below (by −e_β, where β exceeds
  all the supports). G↑ is G with the upper topology: the open sets are the up-sets with no least
  element. Its properties:
  - *Homogeneous* (by translations), so it has **open orbits**.
  - *Not R₀.* For x < y, x ∈ cl{y} but y ∉ cl{x}.
  - *Countably compact.* A countable cover by proper up-sets U_n ⊆ (b_n, ∞) misses a lower bound of
    the b_n, so a countable cover must contain G itself. Hence G↑ is countably metacompact too.
  - *Sequentially compact.* Every sequence converges to any of its lower bounds.
- **Σ = ⊔_{n≥1} I_n**, the sum of indiscrete spaces of n points.
  - A homeomorphism maps each class of indistinguishable points onto a class of the same size, and the
    classes are the I_n. So the orbits are the I_n, which are open and infinitely many.
  - Σ is not T₁.

---

## The combinations

**Line 1: semi-hausdorff + not-{k2-hausdorff, k1-hausdorff, kc-space, kc-square} + third.**
For the thirds fgh, acyclic, rationally acyclic, weakly locally contractible, weakly locally simply
connected and embedded-arc connected, the witness is **Q**. For the third not-G_δ-diagonal, the witness
is **two-limit-lattice × [0, ω₁]** (or Q × [0, ω₁]), by F1. [0, ω₁] has no G_δ-diagonal, because a
G_δ-diagonal makes each point a G_δ, and ω₁ is not one.

**Line 2: semi-hausdorff + not-unique-sequential-limits + third.** The third closed retracts is
witnessed by **W**. The thirds fgh, acyclic and weakly locally contractible are witnessed by **Q**.

**Line 3: semi-hausdorff + not-locally-hausdorff + third.** Let K be converging-sequence-non-hausdorff
(recorded: semi-Hausdorff, not locally Hausdorff, T₁). By F1:

| third | witness |
|---|---|
| not-gdelta-diagonal | K × [0, ω₁] |
| not-countable-tightness | K × [0, ω₁] (ω₁ ∈ cl [0, ω₁), and no countable set reaches it) |
| not-cgwh | K × Arens–Fort space |
| nowhere-locally-compact | K × ℚ |
| not-cardinality-at-most-c | K × D, with D discrete of size 2^c |
| embedded-arc-connected | **Z** |

The Arens–Fort space is Hausdorff and not a k₂-space: its compact sets are finite, so every set passes
the test, yet the space is not discrete.

**Line 4: not-kc-space + unique-sequential-limits + third (path connected, arc connected, locally path
connected, locally arc connected).** The witness is **H\*_S**.

**Line 5: locally path connected (or locally arc connected) + US + third.**

- not-k1-hausdorff and not-kc-square: the witness is **H\* = (ℓ²)\***, which is even k₂-Hausdorff and
  KC.
- not-locally-embedded-arc-connected: **open** (see the end of this file).

**Line 6: semiregular + not-sober + third.**

- unique-sequential-limits and weak-hausdorff: the witness is **Y**.
- not-countable-tightness: the witness is **Y**, or P([0, ω₁]).
- closed-retracts: **open.** By F3 the witness must be T₁, so it needs a closed irreducible
  infinite subspace without a generic point, inside a semiregular space with closed retracts. Y fails
  because the points of F are interchangeable (the retraction a ↦ w).

**Line 7.**

- closed-retracts + semiregular + not-US: the witness is **W**.
- core-compact + not-cgwh + semi-hausdorff: the witness is the **space Ψ₂** below.
- core-compact + not-cgwh + closed-retracts: **open** (Ψ₂ fails closed retracts, see below).

*Ψ₂.* The isolated points are a_{m,k} (private to column m), b_{n,k} (private to row n) and d_{m,n}
(shared). Let A_m = {a_{m,k}}_k ∪ {d_{m,n}}_n and B_n = {b_{n,k}}_k ∪ {d_{m,n}}_m. Add points p_m, q_n,
c and r, with neighbourhood bases:

- p_m: {p_m} ∪ (A_m minus a finite set);
- q_n: {q_n} ∪ (B_n minus a finite set);
- c: {c} ∪ ⋃_{m ≥ N} ({p_m} ∪ A_m);
- r: {r} ∪ ⋃_{n ≥ N} ({q_n} ∪ B_n).

Properties:

- **Compact basic neighbourhoods.** Each basic neighbourhood is compact: for c, the member of a cover
  containing c leaves finitely many convergent sequences {p_m} ∪ A_m. So Ψ₂ is locally compact,
  hence **core-compact**.
- **Not weak Hausdorff, hence not CGWH.** The map ω+1 → Ψ₂ with n ↦ d_{n,n} and ω ↦ c is continuous,
  but r lies in the closure of its image.
- **Semi-Hausdorff.** The inseparable pairs are {c, r} and {p_m, r}, and symmetrically {q_n, c}.
  - The sets {p_m} ∪ A_m, U_N and V_N are regular open. The closure adds only r, or only r and the
    q_n, or only c and the p_m, and none of these added points is interior, because of the private
    points a and b.
  - That handles both orders of each inseparable pair. All other pairs are Hausdorff-separated.
- **Fails closed retracts.** Fix the points d_{n,n} and r. Send a_{m,k}, b_{m,k} and d_{m,k} to
  d_{j,j} with j = max(m, k), and send every p_m, q_n, c to r. This retracts Ψ₂ onto
  {d_{n,n}} ∪ {r}, which is not closed.

**Line 8: not-sober + pair (F2: products with I₂).**

| pair | witness |
|---|---|
| completely normal + not radial | arens-space × I₂ |
| not weakly locally compact + collectionwise normal | baire-space × I₂ |
| nowhere locally compact + paracompact | baire-space × I₂ |
| not dim ≤ 1 + quasi-sober | real-projective-plane × I₂ |
| rationally acyclic + not unique path class | real-projective-plane × I₂ |

For the first row, Arens space is countable, regular and not Fréchet. The recorded values are used.

**Line 9.**

- *(a) pseudonormal + R₀ + {not regular, not R₁, not semiregular}.* The witness is
  **cofinite-reals × indiscrete-reals** (F2). The underlying fact is the recorded
  `t1-pseudonormal-implies-regular`, and more generally this: a pseudonormal R₀ space in which every
  point closure is countable is regular, because cl{x} is a countable closed set disjoint from any
  closed F ∌ x. Hence such a space is also R₁ and semiregular. So the witnesses must have uncountable
  point closures.
- *(b) hereditarily paracompact + pseudonormal + {not normal, not CWN, not shrinking}.* The witness is
  **cofinite-reals × indiscrete-reals** again, or cofinite-naturals × indiscrete-reals. Every subspace
  of a cofinite space is compact, so the product is hereditarily paracompact. Two point classes
  {x} × I and {y} × I form a discrete pair that cannot be separated. The cover
  {(X − x) × I, (X − y) × I} has no shrinking. Note that T₁ cannot occur here: a paracompact regular
  space is normal, by Dieudonné's argument, which does not use T₂.
- *(c) cardinality < c + pseudonormal + {not normal, not dim ≤ 1}.* **Independent.**
  - Under CH, a space of cardinality < c is countable, so it is normal (recorded
    `pseudonormal-countable-implies-normal`) and has dim ≤ 1 (recorded
    `normal-less-than-continuum-implies-dim-at-most-one`).
  - Under ¬CH, **cofinite-naturals × I_{ω₁}** has cardinality ω₁ < c, is pseudonormal (F2), not normal,
    and not dim ≤ 1 (recorded for cofinite-naturals, carried over by F2).
  - So the combination holds exactly when ¬CH.

**Line 10.**

- gdelta-space + not-gdelta-diagonal + not-R₁: the witness is **cofinite-naturals × I₂**.
  Cofinite-naturals is a G_δ space, since finite sets are countable intersections of cofinite sets,
  and it is T₁ and not T₂. F2 then applies.
- open-orbits + not-R₀ + {countably compact, countably metacompact, sequentially compact}: the witness
  is **G↑**. It cannot be finite: a finite space with open orbits is R₀. Each orbit is clopen and
  homogeneous, and in a homogeneous finite preorder every point is minimal, so the specialisation
  preorder is an equivalence relation.
- not-finitely-many-orbits + open-orbits + not-T₁: the witness is **Σ**.

## Open items (attempted)

1. **semiregular + not sober + closed retracts** (line 6).
   - The witness is T₁ by F3. It needs a closed hyperconnected subspace F without a generic point.
   - Cocountable F inside Y-type spaces fails, because of the interchange retraction. Adding hairs or
     cones does not help, since the retraction collapses a's private part onto w's.
   - A sequential US witness would have closed retracts by the recorded theorem. But I could not find a
     sequential US hyperconnected T₁ subspace: the cocountable-over-clubs topology on ω₁ is not
     sequential.
2. **core-compact + not CGWH + closed retracts** (line 7). Ψ₂ and W each satisfy part of it. The wall
   trick (connected private strips) is incompatible with the compact neighbourhoods that
   core-compactness needs at c.
3. **locally path connected + US + not locally embedded-arc connected** (line 5).
   - A witness must be non-Hausdorff, because Hausdorff path-connected open sets are arc connected by
     embedded arcs.
   - A doubled point at infinity of ℓ² breaks US (n·e₁ converges to both points).
   - In H\*_S, injective paths through ∞ can fail to be embeddings, but small neighbourhoods remain
     embedded-arc connected through rays.

```json
[
 {"literals": {"semi-hausdorff": true, "semiregular": true, "t1": true, "unique-sequential-limits": false, "kc-space": false, "k1-hausdorff": false, "k2-hausdorff": false, "kc-square": false, "locally-hausdorff": true, "first-countable": true, "contractible": true, "acyclic": true, "rationally-acyclic": true, "finitely-generated-homology": true, "weakly-locally-contractible": true, "weakly-locally-simply-connected": true, "embedded-arc-connected": true, "path-connected": true, "closed-retracts": false, "sober": true}, "verdict": "space", "statement": "Q: the quadrant [0,inf)^2 with two ends c (x->inf) and r (y->inf)", "confidence": "high"},
 {"literals": {"semi-hausdorff": true, "semiregular": true, "t1": true, "unique-sequential-limits": false, "kc-space": false, "k1-hausdorff": false, "k2-hausdorff": false, "kc-square": false, "closed-retracts": true, "path-connected": false}, "verdict": "space", "statement": "W: the walled quadrant (ends c and r whose neighbourhoods avoid thick vertical, resp. horizontal, walls)", "confidence": "high"},
 {"literals": {"semi-hausdorff": true, "kc-space": false, "k1-hausdorff": false, "k2-hausdorff": false, "kc-square": false, "gdelta-diagonal": false}, "verdict": "space", "statement": "two-limit-lattice x [0, omega_1]", "confidence": "high"},
 {"literals": {"semi-hausdorff": true, "locally-hausdorff": false, "gdelta-diagonal": false, "countable-tightness": false}, "verdict": "space", "statement": "converging-sequence-non-hausdorff x [0, omega_1]", "confidence": "high"},
 {"literals": {"semi-hausdorff": true, "locally-hausdorff": false, "cgwh": false}, "verdict": "space", "statement": "converging-sequence-non-hausdorff x Arens-Fort space", "confidence": "high"},
 {"literals": {"semi-hausdorff": true, "locally-hausdorff": false, "nowhere-locally-compact": true}, "verdict": "space", "statement": "converging-sequence-non-hausdorff x rationals", "confidence": "high"},
 {"literals": {"semi-hausdorff": true, "locally-hausdorff": false, "cardinality-at-most-c": false}, "verdict": "space", "statement": "converging-sequence-non-hausdorff x discrete space of size 2^c", "confidence": "high"},
 {"literals": {"semi-hausdorff": true, "locally-hausdorff": false, "embedded-arc-connected": true, "unique-sequential-limits": false}, "verdict": "space", "statement": "Z: copies Q_k of the two-ended quadrant attached at 1/k to [0,1], shrinking to 0", "confidence": "high"},
 {"literals": {"kc-space": false, "unique-sequential-limits": true, "k2-hausdorff": true, "path-connected": true, "arc-connected": true, "locally-path-connected": true, "locally-arc-connected": true, "compact": true, "t2": false}, "verdict": "space", "statement": "one-point compactification of l^2 x (cocountable hedgehog with omega_1 spines)", "confidence": "high"},
 {"literals": {"locally-path-connected": true, "locally-arc-connected": true, "unique-sequential-limits": true, "k2-hausdorff": true, "kc-space": true, "k1-hausdorff": false, "kc-square": false, "t2": false, "compact": true, "locally-embedded-arc-connected": true}, "verdict": "space", "statement": "one-point compactification of Hilbert space l^2", "confidence": "high"},
 {"literals": {"locally-path-connected": true, "unique-sequential-limits": true, "locally-embedded-arc-connected": false}, "verdict": "open", "statement": "lpc US space that is not locally embedded-arc connected", "confidence": "low"},
 {"literals": {"semiregular": true, "sober": false, "t1": true, "unique-sequential-limits": true, "kc-space": true, "weak-hausdorff": true, "kc-square": true, "countable-tightness": false, "closed-retracts": false}, "verdict": "space", "statement": "Y: uncountable cocountable F with an isolated column converging to each point", "confidence": "high"},
 {"literals": {"semiregular": true, "sober": false, "closed-retracts": true}, "verdict": "open", "statement": "semiregular non-sober space with closed retracts", "confidence": "low"},
 {"literals": {"core-compact": true, "locally-compact": true, "cgwh": false, "weak-hausdorff": false, "semi-hausdorff": true, "closed-retracts": false, "unique-sequential-limits": false}, "verdict": "space", "statement": "Psi_2: two-limit Psi-type space (columns and rows with private points and own limits, plus limits c, r)", "confidence": "medium"},
 {"literals": {"core-compact": true, "cgwh": false, "closed-retracts": true}, "verdict": "open", "statement": "core-compact non-CGWH space with closed retracts", "confidence": "low"},
 {"literals": {"sober": false, "completely-normal": true, "radial": false}, "verdict": "space", "statement": "arens-space x indiscrete pair", "confidence": "high"},
 {"literals": {"sober": false, "weakly-locally-compact": false, "collectionwise-normal": true, "nowhere-locally-compact": true, "paracompact": true}, "verdict": "space", "statement": "baire-space x indiscrete pair", "confidence": "high"},
 {"literals": {"sober": false, "quasi-sober": true, "dim-at-most-one": false, "rationally-acyclic": true, "unique-path-class": false}, "verdict": "space", "statement": "real-projective-plane x indiscrete pair", "confidence": "high"},
 {"literals": {"pseudonormal": true, "r0": true, "regular": false, "r1": false, "semiregular": false, "hereditarily-paracompact": true, "normal": false, "collectionwise-normal": false, "shrinking": false}, "verdict": "space", "statement": "cofinite-reals x indiscrete-reals", "confidence": "high"},
 {"literals": {"cardinality-less-than-c": true, "pseudonormal": true, "normal": false}, "verdict": "independent", "statement": "holds iff not CH: CH makes it countable hence normal; under not-CH cofinite-naturals x indiscrete(omega_1)", "confidence": "high"},
 {"literals": {"cardinality-less-than-c": true, "pseudonormal": true, "dim-at-most-one": false}, "verdict": "independent", "statement": "holds iff not CH: CH gives countable pseudonormal -> normal -> dim<=1; under not-CH cofinite-naturals x indiscrete(omega_1)", "confidence": "high"},
 {"literals": {"gdelta-space": true, "gdelta-diagonal": false, "r1": false}, "verdict": "space", "statement": "cofinite-naturals x indiscrete pair", "confidence": "high"},
 {"literals": {"open-orbits": true, "r0": false, "countably-compact": true, "countably-metacompact": true, "sequentially-compact": true, "compact": false}, "verdict": "space", "statement": "upper topology on an ordered group in which countable sets are bounded below (lex-ordered direct sum of omega_1 copies of Z)", "confidence": "high"},
 {"literals": {"open-orbits": true, "finitely-many-orbits": false, "t1": false}, "verdict": "space", "statement": "disjoint sum of indiscrete spaces of sizes 1, 2, 3, ...", "confidence": "high"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
