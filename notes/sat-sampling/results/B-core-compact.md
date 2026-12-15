# Cluster B (core-compact, local compactness, Baire): results

Summary. Four facts settle 13 of the 33 combinations.

1. **(T1) Quasi-sober core-compact spaces are locally compact, and quasi-sober locally compact spaces
   are Baire.** This rules out every combination that contains `quasi-sober` (6 of them).
2. **(S1) The closed extension of the coded cylinder space** is core-compact, not weakly locally
   compact, and contractible (3 combinations).
3. **(S2) The Hofmann–Lawson space** is not weakly locally compact (the recorded Lean proof already
   shows this), Menger, and not σ-compact (1 combination).
4. **(S3) The product of the cofinite naturals and the real line** is locally compact, meagre and
   not an F-space (3 combinations).

The rest, the "normal-like" and "Hausdorff-like" third literals, remain **open**. I attempted each
and record partial results below: every T1 or regular case is impossible, and so is every first
countable case.

---

## T1. Quasi-sober + core-compact ⇒ locally compact; quasi-sober + locally compact ⇒ Baire

**Theorem.** (a) A quasi-sober core-compact space is locally compact. (b) A quasi-sober locally
compact space is Baire. (c) Hence a quasi-sober core-compact space is Baire. So is a quasi-sober
space with a basis of compact open sets, since such a space is locally compact (inside any open
$U\ni x$ there is a compact open $K\ni x$, and $K$ is a compact neighbourhood).

*Reduction to T₀.* Let $q:X\to X_0$ be the Kolmogorov quotient. The map $W\mapsto q^{-1}W$ is an
isomorphism of open-set lattices, and every open set of $X$ is $q$-saturated. Hence:

- $X$ is core-compact iff $X_0$ is, since $\ll$ is defined from the lattice.
- $X$ is Baire iff $X_0$ is. Density of an open set, and nonemptiness of an intersection of opens
  with an open set, are lattice notions. Equivalently, a set $A\subseteq X_0$ is nowhere dense
  iff $q^{-1}A$ is.
- $C\subseteq X_0$ is compact iff $q^{-1}C$ is compact. Every open cover of $q^{-1}C$ consists of
  saturated sets, so it is the preimage of a cover of $C$.
- Irreducible closed sets correspond, and $F=\overline{\{p\}}$ iff $q^{-1}$ of the closed set
  $\overline{\{q(p)\}}$ is $F$. So $X$ is quasi-sober iff $X_0$ is quasi-sober, and then $X_0$ is
  sober, by the recorded theorem `quasi-sober-t0-implies-sober`.
- If $X_0$ is locally compact then so is $X$: preimages of compact neighbourhoods are compact
  neighbourhoods, and neighbourhoods of $x$ are preimages of neighbourhoods of $q(x)$.
  Conversely, if $X$ is locally compact then so is $X_0$: images of compact sets are compact, and
  $q$ is open onto its image, because every open set is saturated.

*(a)* $X_0$ is sober and core-compact, so it is locally compact by the recorded
`sober-core-compact-implies-locally-compact`. By the reduction, $X$ is locally compact.

*(b)* $X_0$ is sober, hence well-filtered (`sober-implies-well-filtered`), and locally compact. So
it is Baire (`locally-compact-well-filtered-implies-baire`), and therefore $X$ is Baire.
$\blacksquare$

For completeness, here is the direct proof of the step used in (a). Let $X$ be sober and
core-compact, $x\in U$ open. Choose $V\ll U$ with $x\in V$. By interpolation in the continuous lattice
$\mathcal O(X)$ choose $V\ll\cdots\ll W_2\ll W_1\ll U$. Then $\mathcal F=\{W:W\supseteq W_n\text{ for
some }n\}$ is a Scott-open filter. By Hofmann–Mislove, $K=\bigcap_n W_n$ is compact (saturated). Since
$x\in V\subseteq K\subseteq U$, $K$ is a compact neighbourhood of $x$ inside $U$.

**Combinations settled (impossible):**
- core-compact + not-weakly-locally-compact + quasi-sober (minimal: core-compact + quasi-sober +
  not-locally-compact, since locally compact ⇒ weakly locally compact)
- core-compact + not-locally-compact + quasi-sober (that minimal form)
- not-baire + quasi-sober + core-compact (by (c))
- not-baire + quasi-sober + compact-open-basis (by (c), or by (b) via local compactness)
- not-baire + locally-compact + quasi-sober (by (b))

None of these is recorded yet: the recorded theorems need T₀ or sobriety. Adding
"quasi-sober + core-compact ⇒ locally compact" and "quasi-sober + locally compact ⇒ Baire" closes
all five.

---

## S1. Closed extension of the coded cylinder space

Let $Y$ be the [coded cylinder space](../../../content/spaces/coded-cylinder-space/index.md), and $Y^+$
its closed extension: a new point $p$ is added, and the open sets are $\varnothing$ and $U\cup\{p\}$
for $U$ open in $Y$.

- **Core-compact**: recorded transfer `closed-extension-core-compact`. Directly: $V\cup\{p\}\ll
  U\cup\{p\}$ in $Y^+$ iff $V\ll U$ in $Y$, and $\{p\}$ is a compact open neighbourhood of $p$.
- **Not weakly locally compact**: recorded transfer `closed-extension-weakly-locally-compact`
  ($Y^+$ is weakly locally compact iff $Y$ is). Directly: if $K$ is a compact neighbourhood of
  $y\in Y$ in $Y^+$, then $K\cap Y$ is compact in $Y$, because a cover $\{O_i\}$ of $K\cap Y$ gives a
  cover $\{O_i\cup\{p\}\}$ of $K$. Also $K\cap Y$ contains the open set $U\ni y$ with
  $U\cup\{p\}\subseteq K$. So $y$ would have a compact neighbourhood in $Y$, but the empty word
  has none.
- **Contractible**: $p$ is a generic point (`closed-extension-has-generic-point`), and
  `has-generic-point-implies-contractible` applies. The homotopy is $H(x,0)=x$ and $H(x,t)=p$ for
  $t>0$. Every nonempty open set $W$ contains $p$, so $H^{-1}W = W\times\{0\}\cup Y^+\times(0,1]$,
  which is open.
- Hence it is **simply connected** (`contractible-implies-simply-connected`), has a **unique path
  class**, and is **acyclic**, so it has **finitely generated total homology**
  (`contractible-implies-acyclic`).
- Other easy values: hyperconnected, separable, path connected, locally path connected, countable,
  second countable, T₀ but not T₁, not normal (`closed-extension-not-normal`, since $Y$ is T₁ with
  two points), Lindelöf, σ-compact (closed-extension transfers), not compact, not locally compact,
  strongly Choquet (`has-generic-point-implies-strongly-choquet`).

The closed extension of the countable branch space, or of the Hofmann–Lawson space, works the same
way.

**Combinations settled (space):** core-compact + not-wlc + {simply-connected, unique-path-class,
finitely-generated-homology}.

---

## S2. Hofmann–Lawson space: core-compact, Menger, not σ-compact (and not weakly locally compact)

Let $X=$ the [Hofmann–Lawson space](../../../content/spaces/hofmann-lawson-space/index.md), which is
$\subseteq P=[0,1]\times(0,1)_{\rm low}$, and let $\pi:X\to[0,1]$ be the first projection. It is
continuous, and every fibre $X_x$ is dense in $(0,1)$: it is either the rationals or the
irrationals.

**Not weakly locally compact.** The Lean proof `HofmannLawsonSpace.not_locallyCompactSpace` takes
an arbitrary compact neighbourhood $K$ of a point and derives a contradiction. So it already
proves that no point has a compact neighbourhood, i.e. $\neg$`weakly-locally-compact`. The current
record of `weakly-locally-compact` (unknown) can be upgraded with essentially the same Lean.

The core of that argument is used below. Let $K$ be compact and $c<d$ rationals with
$K\cap\pi^{-1}(x)\ne\varnothing$ for every $x\in[c,d]$. Then each such fibre of $K$ has a greatest
height $h(x)$ (`exists_max_fibre_of_isCompact`). The sets $F_q=\pi(K\cap\{y\ge q\})$ are closed
(`isClosed_proj_ge`). Then $h(x)\in\mathbb Q$ iff $x$ has a greatest rational $q$ with $x\in F_q$.
The diagonal set $S$ was built so that some $x\in[c,d]$ violates this. So **no compact set meets
every fibre over a nondegenerate interval.**

**Not σ-compact.** Suppose $X=\bigcup_n K_n$ with each $K_n$ compact. The sets $\pi(K_n)$ are
compact, and they cover $[0,1]$ because every fibre is nonempty. By the Baire category theorem,
some $\pi(K_n)$ contains an interval $[c,d]$ with $c<d$ rational. That contradicts the previous
paragraph. $\blacksquare$

**Menger.** The restriction map $\mathcal O(P)\to\mathcal O(X)$, $U\mapsto U\cap X$, is a lattice
isomorphism. The open sets of $P$ are $\{(x,y):y<f(x)\}$ for lower semicontinuous
$f:[0,1]\to[0,1]$, and $f(x)=\sup\{y\in X_x: (x,y)\in U\}$ is recovered by fibre density. This is
the isomorphism used for the recorded core-compactness. The Menger property is stated purely in
terms of the lattice: covers, and finite subfamilies whose union is the top. So $X$ is Menger iff
$P$ is. And $P$ is σ-compact: $P=\bigcup_n [0,1]\times(0,1-1/n]$, and each piece is a product of
two compact spaces, since a subset of $(0,1)_{\rm low}$ with a maximum is compact. A σ-compact
space is Menger: from the $n$-th cover pick finitely many sets covering $K_n$. $\blacksquare$

The same lattice transfer gives Markov-Menger and strategically Menger. In round $n$, cover $K_n$
by finitely many sets. This holds provided those properties are defined through covers only; I did
not check their definition pages.

**Combination settled (space):** core-compact + menger + not-sigma-compact. Profile: also
not weakly locally compact, not locally relatively compact, Lindelöf, second countable, T₀, not
Baire, not normal (recorded).

---

## S3. Cofinite naturals × real line

$X=\mathbb N_{\rm cof}\times\mathbb R$, using the recorded spaces `cofinite-naturals` and
`real-line`.

- **Locally compact**: both factors are (recorded), and `product-locally-compact` applies.
- **Not of second category**: $\mathbb N_{\rm cof}$ is not of second category (recorded). The
  property passes to products by `product-second-category-factors`, since
  $\bigcup_n (\{n\}\times\mathbb R)$ is a union of nowhere dense sets.
- **Not an F-space**: the real line is not one (recorded), and `product-f-space-factors` applies
  (both factors are nonempty). Explicitly, the cozero sets $\mathbb N\times(0,\infty)$ and
  $\mathbb N\times(-\infty,0)$ are disjoint, and their closures meet in $\mathbb N\times\{0\}$.
- Hence **not a zero-set F-space** (`zero-set-f-space-implies-f-space`) and **not basically
  disconnected** (`basically-disconnected-implies-zero-set-f-space`).
- Also: T₁, not Hausdorff, connected, second countable, σ-compact, not Baire.

The recorded locally compact spaces that are not of second category all have constant real
functions: they are hyperconnected-like. This is why the gap appeared.

**Combinations settled (space):** locally-compact + not-second-category + {not-f-space,
not-basically-disconnected, not-zero-set-f-space}.

---

## Open: core-compact + not-wlc + {normal, pseudonormal, collectionwise-normal, completely-normal, fully-t4, shrinking, strongly-collectionwise-normal, hereditarily-paracompact, dim-at-most-one, finite-dimensional, weakly-infinite-dimensional}; core-compact + not-lc + hereditarily-paracompact; core-compact + not-lrc + {fully-t4, hereditarily-paracompact}

**Proved partial results.**
- A regular core-compact space is locally compact. Let $x\in U$, $V\ll U$ with $x\in V$, and $W\ni x$
  with $\overline W\subseteq V$. A cover $\{O_i\}$ of $\overline W$ gives the cover
  $\{O_i\cap U\}\cup\{U\setminus\overline W\}$ of $U$. A finite subcover of $V$ gives one of
  $\overline W$, so $\overline W$ is a compact neighbourhood inside $U$.
- A T₁ normal space, and a T₁ pseudonormal space (a point is a countable closed set), is regular. So
  every **T₁** example is impossible for normal, pseudonormal, collectionwise normal, completely
  normal, shrinking (shrinking ⇒ normal: shrink the cover $\{X\setminus A, X\setminus B\}$) and
  fully T₄ (⇒ normal).
- A hyperconnected T₁ space that is hereditarily paracompact is Noetherian, hence locally compact.
  In a hyperconnected space every locally finite family of nonempty open sets is finite, so
  paracompact means compact; every open subspace is again hyperconnected. So the countable branch
  space and the closed extensions cannot help there.

**What I tried.** I tried to build a non-T₁ **ultraconnected** core-compact space that is not
weakly locally compact. Ultraconnected means every finite open cover contains $X$. That would give
normal, pseudonormal, collectionwise normal, dimension 0 (so dim ≤ 1, finite-dimensional) and
weakly infinite-dimensional (all partitions empty) at once.

- Ordinal sums and closed extensions fail: a point whose closure contains a whole open set gives
  a compact neighbourhood.
- Hofmann–Lawson-type subspaces $A\subseteq Z\times(0,1)_{\rm low}$ have the frame of
  $Z\times(0,1)_{\rm low}$, which is ultraconnected iff $Z$ is. But the known non-compactness
  argument needs $Z$ T₁ and regular. With $Z$ a Scott or lower-type chain, the principal saturations
  $\uparrow p$ are compact neighbourhoods.
- A promising variant adjoins points $z_F$ ($F\subseteq[0,1]$ finite) to the Hofmann–Lawson space.
  Its basic open sets are $\{(x,y)\in A:y<f(x)\}\cup\{z_F: f\equiv1\text{ on }F\}$. It is
  ultraconnected and has saturations with empty interior. I did not verify core-compactness or the
  absence of compact neighbourhoods.

I know of no literature on these combinations.

## Open: core-compact + k2-hausdorff + not-cgwh; locally-compact + k2-hausdorff + {not-strongly-choquet, not-cgwh}; not-baire + locally-compact + {semiregular, k2-hausdorff, unique-sequential-limits}

**Proved partial results.**
- A first countable space with unique sequential limits is Hausdorff. If $x,y$ cannot be
  separated, pick $z_n\in U_n\cap V_n$ from decreasing neighbourhood bases; then $z_n$ converges
  to both. A Hausdorff core-compact space is sober, hence locally compact. A locally compact
  Hausdorff space is CGWH, strongly Choquet and Baire. So every **first countable** example of
  these combinations is impossible ($k_2$-Hausdorff ⇒ unique sequential limits is recorded).
- A locally compact KC space is Hausdorff. Given $x\ne y$, take a compact neighbourhood $K$ of $x$
  missing $y$; it is closed, so $\operatorname{int}K$ and $X\setminus K$ separate. So a positive
  answer needs a space that is $k_2$-Hausdorff but not KC.
- A locally compact regular space is Baire (recorded). In the semiregular case the usual nested
  compact neighbourhoods argument breaks, because decreasing compact sets need not meet without
  closedness. I found neither a proof nor a counterexample.

**Remark.** The doubled-top $\omega_1+1$ (two copies of $\omega_1$) is locally compact with unique
sequential limits and not Hausdorff, but it is Baire and not $k_2$-Hausdorff (use the identity
maps from $\omega_1+1$). A non-first-countable example built in that spirit, with no isolated
points, is the natural candidate for not-baire + locally-compact + unique-sequential-limits.

```json
[
 {"literals": {"quasi-sober": true, "core-compact": true, "locally-compact": false}, "verdict": "impossible", "statement": "A quasi-sober core-compact space is locally compact (Kolmogorov quotient + Hofmann–Lawson for sober spaces).", "confidence": "high"},
 {"literals": {"quasi-sober": true, "core-compact": true, "weakly-locally-compact": false}, "verdict": "impossible", "statement": "Quasi-sober core-compact spaces are locally compact, hence weakly locally compact.", "confidence": "high"},
 {"literals": {"quasi-sober": true, "locally-compact": true, "baire": false}, "verdict": "impossible", "statement": "A quasi-sober locally compact space is Baire (its Kolmogorov quotient is sober, hence well-filtered, and locally compact).", "confidence": "high"},
 {"literals": {"quasi-sober": true, "core-compact": true, "baire": false}, "verdict": "impossible", "statement": "A quasi-sober core-compact space is locally compact, hence Baire.", "confidence": "high"},
 {"literals": {"quasi-sober": true, "compact-open-basis": true, "baire": false}, "verdict": "impossible", "statement": "A space with a basis of compact open sets is locally compact; quasi-sober locally compact spaces are Baire.", "confidence": "high"},
 {"literals": {"core-compact": true, "weakly-locally-compact": false, "locally-compact": false, "has-generic-point": true, "contractible": true, "simply-connected": true, "unique-path-class": true, "acyclic": true, "finitely-generated-homology": true, "hyperconnected": true, "countable": true, "second-countable": true, "t0": true, "t1": false, "normal": false, "compact": false}, "verdict": "space", "statement": "The closed extension of the coded cylinder space.", "confidence": "high"},
 {"literals": {"core-compact": true, "menger": true, "sigma-compact": false, "weakly-locally-compact": false, "locally-relatively-compact": false, "locally-compact": false, "lindelof": true, "second-countable": true, "t0": true, "baire": false, "normal": false, "compact": false}, "verdict": "space", "statement": "The Hofmann–Lawson space: Menger via the lattice isomorphism with the sigma-compact product [0,1] x (0,1)_lower; not sigma-compact by Baire category on the projections plus the recorded diagonal argument.", "confidence": "high"},
 {"literals": {"locally-compact": true, "second-category": false, "f-space": false, "zero-set-f-space": false, "basically-disconnected": false, "baire": false, "t1": true, "t2": false, "connected": true, "second-countable": true, "sigma-compact": true}, "verdict": "space", "statement": "The product of the cofinite naturals and the real line.", "confidence": "high"},
 {"literals": {"core-compact": true, "weakly-locally-compact": false, "normal": true}, "verdict": "open", "statement": "Impossible for T1 (or regular) spaces; a non-T1 ultraconnected example would settle this and the pseudonormal, collectionwise-normal and dimension variants.", "confidence": "low"},
 {"literals": {"core-compact": true, "weakly-locally-compact": false, "hereditarily-paracompact": true}, "verdict": "open", "statement": "Impossible for hyperconnected T1 spaces; general case unresolved.", "confidence": "low"},
 {"literals": {"core-compact": true, "k2-hausdorff": true, "cgwh": false}, "verdict": "open", "statement": "Impossible for first countable spaces (first countable + unique sequential limits implies Hausdorff); general case unresolved.", "confidence": "low"},
 {"literals": {"locally-compact": true, "k2-hausdorff": true, "cgwh": false}, "verdict": "open", "statement": "Impossible for first countable spaces; locally compact KC spaces are Hausdorff, but k2-Hausdorff spaces need not be KC.", "confidence": "low"},
 {"literals": {"locally-compact": true, "k2-hausdorff": true, "strongly-choquet": false}, "verdict": "open", "statement": "Impossible for first countable spaces; general case unresolved.", "confidence": "low"},
 {"literals": {"locally-compact": true, "semiregular": true, "baire": false}, "verdict": "open", "statement": "Locally compact regular spaces are Baire; semiregular case unresolved.", "confidence": "low"},
 {"literals": {"locally-compact": true, "unique-sequential-limits": true, "baire": false}, "verdict": "open", "statement": "Impossible for first countable spaces; a non-first-countable doubled-limit construction is the natural candidate.", "confidence": "low"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
