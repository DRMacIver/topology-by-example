# Referee report on `H-homotopy.md`

I checked each claim against the definitions in `content/properties/` and against recorded data. For
recorded data I used the space files and the derived values from
`python -m topology_by_example.remaining <space>`, all of which carry status `lean`. Every theorem I
cite below exists in `content/theorems/` and has status `lean`.

The definitions that matter here:
- Acyclic and rationally acyclic both build in *nonempty and path connected*.
- Simply connected builds in nonempty and path connected.
- Finitely generated homology means every $H_n(X;\mathbb Z)$ is f.g. and they vanish from some degree on.
- Homology is singular homology throughout.
- Path connected holds for the empty space.
- No property in the cluster carries a separation axiom except T₀, T₁, US, k₂-Hausdorff and weak
  Hausdorff, which are themselves separation axioms.

"Standard" below means a textbook theorem of algebraic topology, not a literature citation:
- cellular homology of CW complexes;
- van Kampen's theorem;
- weak homotopy equivalences induce isomorphisms on singular homology (Hatcher 4.21);
- the Hurewicz theorem for arbitrary $(n-1)$-connected spaces (Hatcher 4.32);
- invariance of domain;
- Mayer–Vietoris for open covers;
- homotopy lifting for covering maps.

## Per-claim verdicts

**[0] rationally acyclic ⇒ path connected. Confirmed.** This holds by definition, as the property
page itself says. `path-connected-implies-sigma-connected` and
`path-connected-implies-open-path-components` are both recorded (lean). ZFC.

**[1] $\bigvee_{\mathbb N}\mathbb{RP}^2$. Confirmed.**
- Cellular homology gives $H_1=\bigoplus\mathbb Z/2$, $H_{\ge2}=0$ and rational acyclicity.
- $\pi_1$ is infinite. A shorter argument than the file's: $\mathbb{RP}^2\vee\mathbb{RP}^2$ is a
  retract, so $\mathbb Z/2*\mathbb Z/2$ injects into $\pi_1$, and that group contains $ab$ of infinite
  order.
- Not aspherical: $\pi_2(\mathbb{RP}^2)=\mathbb Z$ is a retract of $\pi_2$.
- Arc connected: by the recorded `hausdorff-path-connected-implies-arc-connected`.
- k₂: CW complexes are Hausdorff k-spaces.
- Cardinality is $\mathfrak c$.

All 12 literals hold. ZFC.

**[2] $K\vee K$, $K$ the presentation complex of $\langle s,t\mid (st)^2s^{-3}, s^3t^{-5}\rangle$.
Confirmed, with a small repair.**
- This is the standard presentation $(st)^2=s^3=t^5$ of $I^*$.
- The abelianised relation matrix is $\begin{pmatrix}-1&2\\3&-5\end{pmatrix}$, of determinant $-1$,
  so $\partial_2$ is an isomorphism and $K$ is acyclic.
- The argument needs only $\pi_1(K)\ne1$. Rather than rely on the recalled order 120, I checked this
  by machine. In $A_5$, $s=(0\,1\,2)$ and $t=(0\,2\,4\,1\,3)$ satisfy $s^3=t^5=(st)^2=1$, which gives a
  nontrivial homomorphism $\pi_1(K)\to A_5$.
- So $\pi_1(K\vee K)=G*G$ with $G\ne1$, which is infinite by the normal form theorem.
- $K\vee K$ is acyclic, so it is rationally acyclic, with trivial $H_1$, torsion-free and f.g.
  homology, and path connected. It is not simply connected and not contractible.
- The parenthetical "equivalently the punctured Poincaré sphere" is unproved: it is not shown to be
  homotopy equivalent to this particular $K$. Nothing depends on it.

ZFC.

**[3] Warsaw circle. Confirmed, with repair of two small gaps.** I checked against the data's
definition: $A$ is the vertical segment $\{0\}\times[-2,1]$, then the bottom segment, then the right
segment, so $A\supseteq L$ and $e=(0,-1)$.

*Weak contractibility.* The Hahn–Mazurkiewicz step needs a connected domain, so it covers $n\ge1$ only.
The case $n=0$ is path connectedness, which is recorded (`arc-connected`, lean). Two wording fixes:
- When $t\in G$, the second path component of $W\setminus\{t\}$ is $L$ together with the part of $T$
  (not of $A$) from $e$ to $t$. That set is still an arc, so the argument holds.
- From $\pi_n=0$ the file gets acyclicity via the standard fact that weak equivalences induce homology
  isomorphisms. The recorded `acyclic-simply-connected-implies-aspherical` is consistent with this.

*No contractible neighbourhood at points of $L$.* Step 3 does not say why $e\in N$. Repair:
1. $\gamma(t)$ converges to $\gamma(s)\notin T$, so it eventually leaves every compact sub-arc of $T$.
2. By connectedness it then stays in one end of $T$. The $G$-end is excluded by the
   intermediate-value argument.
3. So it stays in the $A$-end. Points of the $A$-end converge only to $e$, so $\gamma(s)=e\in N$.

The lift in step 4 is valid for an arbitrary $N$: a null-homotopic map to $S^1$ lifts by homotopy
lifting. With these fixes the contradiction $g(e)=k=k+1$ stands.

All 9 literals hold; contractible = false and simply connected = true are recorded. ZFC.

A data error I found along the way, which is not the file's fault: the prose of
`content/spaces/warsaw-circle/contractible.md` says "The Warsaw circle is not path-connected". That
is false, since `arc-connected.md` records it as arc connected. The Lean theorem
`warsawCircle_not_contractible` is correct (a lifting argument), so only the prose sentence needs
rewriting.

**[4] Circle. Confirmed.** Every point has a closed-arc neighbourhood, so the circle is weakly
locally contractible. $H_1(S^1;\mathbb Q)=\mathbb Q$, so it is not rationally acyclic, and the
recorded values give not acyclic and not contractible. ZFC.

**[5] $\mathbb{RP}^2\sqcup$ Arens–Fort. Confirmed.**
- Arens–Fort is countable and T₁, so it is totally path disconnected (recorded theorem, lean).
- Its singular complex is therefore that of a discrete set: $H_0$ is free of countably infinite rank
  and $H_{\ge1}=0$.
- So $H_0(X)$ is not f.g., and $H_1=\mathbb Z/2$ is nontrivial torsion.
- Arens–Fort is not k₂ and not k₃: both values are derived in the data (lean). A direct proof is easy:
  compact sets are finite (anticompact), so every subset passes the k₂ test.
- The closed-subspace heredity of k₂ and k₃ in the file is correct.
- No open path components: $\{p\}$ is a path component and is not open.
- Not aspherical: $\pi_2(\mathbb{RP}^2)\ne0$.
- Cardinality is $\mathfrak c$.

All 10 literals hold. ZFC.

**[6] McCord's 6-point $\mathbb S^2$. Confirmed with repair (McCord's theorem is cited, not
proved).** I replaced the citation with a direct argument. Use the down-set topology.
1. $U_\pm=\mathord\downarrow a_2^\pm$ are open. Each is contractible, by the homotopy that is the
   identity for $t<1$ and sends everything to $a_2^\pm$ at $t=1$. This is continuous because an open
   set containing $a_2^\pm$ is all of $U_\pm$.
2. $U_+\cap U_-$ is the 4-point circle $\mathbb S^1$. The same argument on $\mathbb S^1$, with
   intersection $S^0$, gives $\tilde H_1(\mathbb S^1)=\mathbb Z$ by Mayer–Vietoris.
3. Mayer–Vietoris on $\mathbb S^2$ then gives $H_*\cong H_*(S^2)$: f.g., torsion-free, not acyclic.
4. Van Kampen applies, since the intersection $\mathbb S^1$ is path connected, so
   $\pi_1(\mathbb S^2)=1$ and $\mathbb S^2$ is simply connected.
5. Hurewicz gives $\pi_2\cong H_2=\mathbb Z$, so $\mathbb S^2$ is not aspherical.

The remaining values:
- $|X|=6$, so cardinality is less than $\mathfrak c$ and not $\mathfrak c$.
- Not k₃: finite Hausdorff subspaces are discrete, and the space is not discrete.
- k₂ via the recorded `sequential-implies-k2-space`.
- Not arc connected.
- Has an isolated point (a minimal element).
- T₀, not T₁.

All 13 literals hold. ZFC.

**[7] f.g. homology ⇒ open components. Confirmed.** $H_0$ is free on the path components, so there
are finitely many components, and finitely many closed components are clopen. The empty space
causes no trouble. ZFC.

**[8] f.g. homology ⇒ connected quasicomponents. Confirmed** by the same argument. ZFC.

**[9] Closed topologist's sine curve. Confirmed.** The definition matches the data. The path
components are $G\cong(0,1]$ and $L$, both contractible, so $H_*=\mathbb Z^2$ in degree 0. $L$ is not
open. All 5 literals hold. ZFC.

**[10] $\bigsqcup_{n\ge1}\mathbb R^n$. Confirmed.**
- The ball homeomorphism is explicit: $ru+(1-r)a$ maps the closed unit ball onto itself, fixes the
  boundary and sends $0$ to $a$. Extending by the identity gives the support condition.
- A homeomorphism maps components onto components, and invariance of domain separates the
  dimensions, so the orbits are infinite in number.

ZFC.

**[11] connected + basically disconnected ⇒ strongly connected. Confirmed.** The closure of
$\{f>a\}$ is clopen and nonempty, so it is $X$, which contradicts a value below $a$. ZFC.

**[12] path connected + F-space ⇒ strongly connected. Confirmed.** I checked the choice of $t^*$:
$s(t^*)=a$ by continuity from both sides, and $s>a$ on $(t^*,t_1]$. Preimages of open sets under $f$
are cozero sets. The two cozero sets $U,V$ are disjoint and both accumulate at $\gamma(t^*)$.

The side remark about $\beta[0,\infty)\setminus[0,\infty)$ rests on a literature fact (it is a
connected F-space). It is not in the JSON and not needed. ZFC.

**[13] Arrow-point real line. Confirmed, with a trivial fix.**
- The neighbourhood system is a valid base: the basic neighbourhoods of each point are nested, and
  every basic set contains a basic neighbourhood of each of its points.
- $K_{a,b}$ is open and compact.
- Fix: for $c^+$ use $K_{c,c+\varepsilon/2}$, not $K_{c,c+\varepsilon}$, because $(c+\varepsilon)^-$
  lies outside $\{c^+\}\cup E((c,c+\varepsilon))$. The same applies to $c^-$.
- $\rho$ is continuous, since $\rho^{-1}((u,v))=E((u,v))$, and $\mathbb R$ carries its usual
  subspace topology.
- I checked the homotopy $H$ case by case. It gives contractible and simply connected.
- $\rho$ is unbounded, so the space is not pseudocompact and not strongly connected.
- T₀, not T₁ ($x\in\overline{\{x^+\}}$), no isolated point.

All 9 literals hold. ZFC.

**[14] $\mathbb R\vee S$. Confirmed.** The lemma's topology is exactly the `wedge` operator with
Sierpiński's closed point $0$, so $p=1$. I checked the three preimage cases for $H$; they are correct.
- Not arc connected: the preimage of $\{p\}$ under a path is open.
- Not pseudocompact, via $r$.
- Not T₁: $\{p\}$ is not closed.

Contractible is recorded for `real-line`. ZFC.

Lemma part 4 has a gap in general. The file asserts "$Y\setminus\{y_0\}$ is meagre", which is true
only when $Y$ is meagre in itself. The general repair: take a nonempty open meagre $O\subseteq Y$.
Then $O\setminus\{y_0\}$ is open in $X$ (this is where $y_0$ closed is used), nonempty (a meagre set
cannot be an isolated point) and meagre in $X$. The gap does not affect [14] to [16]: for [16] the
file's form holds because $\mathbb R^\infty$ is meagre in itself.

**[15] $S^2\vee S$. Confirmed.** It is homotopy equivalent to $S^2$ and compact. Not aspherical is
recorded for `sphere`. ZFC.

**[16] $\mathbb R^\infty\vee S$. Confirmed.**
- Contractible is recorded for `real-direct-sum`.
- $\mathbb R^\infty$ is T₁, so the basepoint is closed.
- Each $\mathbb R^n$ is closed and nowhere dense in the inductive-limit topology, so $\mathbb R^\infty$
  is meagre and not Baire. Lemma part 4 then holds as stated.
- The first coordinate is unbounded, so the space is not pseudocompact.

ZFC.

**[17] $S^2\times P$, $P$ = `particular-point-finite` (3 points). Confirmed.**
- $P$ is contractible via $H(x,0)=x$ and $H(x,t)=p$ for $t>0$. The file's informal direction does not
  matter.
- So $S^2\times P\simeq S^2$: simply connected, not acyclic, not contractible, not aspherical.
- $\{s\}\times P$ is a closed copy of $P$. Pseudonormality passes to closed subspaces, and $\{a\},\{b\}$
  cannot be separated in $P$.
- Compact.

ZFC.

**[18] closed square $\sqcup$ Carvalho–Rodrigues Dowker P-space. Confirmed.** Every value used is in
the data with status lean:
- square: dim ≤ 1 false; finite-dimensional and WID true (derived);
- $Z$: dim ≤ 1, finite-dimensional and WID true; metacompact, paracompact, sequential and perfectly
  normal false (derived).

The recorded transfer theorems `sum-dim-at-most-one`, `sum-finite-dimensional` and
`sum-weakly-infinite-dimensional` combine these. Each negative property passes to the clopen summand
$Z$.

The file's "the data has it as…" is correct, but only for derived values; no file in the space
directory states them directly. I also checked the mathematics:
- $Z$ is a normal P-space, so $\dim Z=0$ (`normal-p-space-implies-dim-at-most-one`), hence WID.
- A T₁ P-space with $G_\delta$ closed sets is discrete, so $Z$ is not perfectly normal.
- Convergent sequences in a T₁ P-space are eventually constant, so $Z$ is not sequential (it is not
  discrete).

ZFC: the space's page says its construction needs nothing beyond ZFC, and it records no axiom
condition.

**[19] dim ≥ 2 + WID + zero-dimensional: open. The partial theorem is confirmed, and its citation
is not needed.** The step "normal + dim ≤ n ⇒ WID", which the file cites to Engelking, is the recorded
theorem `normal-finite-dimensional-implies-weakly-infinite-dimensional` (lean, with a self-contained
proof). So any normal space with a clopen base and $2\le\dim<\infty$ realises the triple. The
existence of such a space (Kulesza/Mrówka) is only recalled, not checked; the claim is "open", so
this is fine. The remarks on Ψ-spaces and Roy's space are unproved side remarks. ZFC.

**[20], [21], [22] k₂-Hausdorff / US / weak Hausdorff + a nonconstant path ⇒ $|X|\ge\mathfrak c$.
Confirmed.** I checked three steps:
- The coincidence relation $R$ is closed in both the k₂-Hausdorff and US cases (sequentially closed
  in the metric space $[0,1]^2$).
- $[0,1]/R$ is Hausdorff. Saturations of closed sets are closed (projections of compact sets), so
  normality separates classes by saturated open sets.
- In the weak Hausdorff case, the sets $Y\setminus\gamma([0,1]\setminus U_i)$ are disjoint and open
  in $Y$, and they contain the $y_i$.

A connected compact Hausdorff space with at least two points maps onto $[0,1]$, which gives
$|X|\ge\mathfrak c$. ZFC.

**[23] T₁ + not totally path disconnected + $|X|<\mathfrak c$: independent. I checked the ZFC half
($|X|\ge\mathrm{cov}(\mathcal M)$) and repaired one step.**
- The argument that $D$ is nonempty, that each $K\cap D$ is nowhere dense in $D$ (I checked the
  endpoint argument), and that $D$ is perfect is correct.
- Missing step: passing from "a compact perfect metric space covered by $\kappa$ nowhere dense
  sets" to "$\kappa\ge\mathrm{cov}(\mathcal M)$". Repair: a Lusin scheme in $D$ gives a dense
  $G_\delta$ subset $G\cong\mathbb N^{\mathbb N}$. Build $U_{s\frown n}$ pairwise disjoint and open,
  with dense union in $U_s$, $\overline{U_{s\frown n}}\subseteq U_s$ and diameter at most
  $2^{-|s|}$; this is possible because $D$ is perfect. Then $\{K\cap G\}$ covers $\mathbb N^{\mathbb N}$
  by $\kappa$ nowhere dense sets.

So the claim is impossible under CH, under MA, and for countable $X$. The converse reduction is
correct: a partition into $2\le\kappa<\mathfrak c$ closed sets gives a T₁ quotient path.

The consistency half rests only on the recalled Stern (LNM 669, 1978) result, which I did not verify.
Miller's 1980 Sacks-model theorem is, I believe, the same statement. The partial theorem is ZFC; the
independence needs a forcing model.

**[24] $G_\delta$ points variant: open.** The partial theorem is confirmed: $G_\delta$ points imply
T₁, so [23] gives impossibility under $\mathrm{cov}(\mathcal M)=\mathfrak c$. The reformulation in
terms of saturated closed sets is correct. That impossibility needs an axiom beyond ZFC.

## Citation-dependent steps

- McCord's theorem in [6]: replaced by Mayer–Vietoris, van Kampen and Hurewicz.
- Engelking's theorem on partitions in [19]: replaced by the recorded lean theorem.
- Stern's partition in [23]: not replaced. It concerns only the consistency half of an "independent"
  verdict.
- Remarks not in the JSON (the remainder of $\beta[0,\infty)$, Roy's space, Kulesza/Mrówka): unchecked
  and immaterial.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "by definition; both follow-up theorems recorded (lean)", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "CW wedge of RP^2; pi_1 infinite via retract Z/2*Z/2; arc connected via recorded Hausdorff theorem", "zfc": true},
 {"index": 2, "verdict": "confirmed", "note": "det -1 gives acyclic; pi_1(K) nontrivial checked by explicit map to A5 (s=(012), t=(02413)); punctured Poincare sphere remark unproved and unused", "zfc": true},
 {"index": 3, "verdict": "repaired", "note": "n=0 case uses recorded path connectedness; why e in N supplied (the A-end converges only to e); content/spaces/warsaw-circle/contractible.md prose wrongly says not path-connected", "zfc": true},
 {"index": 4, "verdict": "confirmed", "note": "closed arc neighbourhoods", "zfc": true},
 {"index": 5, "verdict": "confirmed", "note": "Arens-Fort k2/k3 false and TPD are derived lean values (anticompact)", "zfc": true},
 {"index": 6, "verdict": "repaired", "note": "McCord citation replaced: contractible U_+, U_- with Mayer-Vietoris, van Kampen and Hurewicz", "zfc": true},
 {"index": 7, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 8, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 9, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 10, "verdict": "confirmed", "note": "explicit ball homeomorphism; invariance of domain", "zfc": true},
 {"index": 11, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 12, "verdict": "confirmed", "note": "remark on the remainder of beta[0,inf) is an unchecked aside", "zfc": true},
 {"index": 13, "verdict": "repaired", "note": "trivial: use K_{c,c+eps/2} for the basis at c^+ (and likewise at c^-); rest checked", "zfc": true},
 {"index": 14, "verdict": "confirmed", "note": "lemma part 4 needs the general repair given in the report, but this instance does not use it", "zfc": true},
 {"index": 15, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 16, "verdict": "confirmed", "note": "R^infty meagre in itself, so lemma part 4 holds as stated", "zfc": true},
 {"index": 17, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 18, "verdict": "confirmed", "note": "all summand values are derived lean values; sum transfer theorems recorded", "zfc": true},
 {"index": 19, "verdict": "confirmed", "note": "open; partial theorem is recorded lean theorem normal-finite-dimensional-implies-weakly-infinite-dimensional; existence of a witness not checked", "zfc": true},
 {"index": 20, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 21, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 22, "verdict": "confirmed", "note": "", "zfc": true},
 {"index": 23, "verdict": "repaired", "note": "ZFC bound |X|>=cov(M) confirmed after supplying the dense-G_delta Baire-space step; consistency half rests on unverified Stern citation", "zfc": false},
 {"index": 24, "verdict": "confirmed", "note": "open; G_delta points imply T1, so impossible under cov(M)=c", "zfc": false}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
