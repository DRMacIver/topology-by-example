# R2-Q: core-compact + not weakly locally compact + normal-type properties

Definitions used are those of `content/properties/*.md`. No separation axiom is assumed anywhere.
Neither the constructions nor the proofs below rely on a literature citation.

## Notebook (dead ends, kept short)

- If you add a point $p$ that lies in the closure of every point, the only open set containing $p$ is the whole
  space. That space is then compact, so it is weakly locally compact. This is the open extension. It does settle
  the "not locally compact + fully T₄" variant (S2 below).
- A general obstruction: if some point $z$ lies in $\overline{\{v\}}$ for every $v$ in an open $V\ni x$, then
  $V\cup\{z\}$ is a compact neighbourhood of $x$, because every open set containing $z$ contains $V$. Coarsenings
  of $[0,1]\times L$ of the form "f ≥ ρ(sup f)" all have such points. So do Scott topologies of continuous posets:
  a frame-dense subspace meets $\downarrow b$ for each $b\ll a$.
- Lower bounds indexed by finite sets $F$, placed at the top of the fibres (so that $z_F\in O_f$ iff $f\equiv1$
  on $F$, or on a neighbourhood of $F$), are **not** core-compact at $z_F$. For each $n$ choose $m_n$ with
  $g(m_n)>t_n$ and use the cover by $\min(f,k_G)$, where $k_G(m_n)=t_{n-1}$. Points high in the fibres over
  $m_n$ stay uncovered.
- The fix is to put lower bounds at **every finite level**: points $z_{G,t}$ whose open sets need only $f>t$ on
  $G$, together with a down-closed record of which $(G,t)$ belong to the open set. The neighbourhood $\downarrow(F,s)$
  then contains only finitely many $G$, and each $z_{G,s}$ drags all lower levels with it. This works (S1).

---

## S1. The levelled finite-set hull $X(H)$ (example)

**Input.** $H$ is any core-compact space with a point $h_0$ that has no compact neighbourhood. For instance, take
the coded cylinder space with $h_0=e$ (recorded in Lean: core-compact, `not_weaklyLocallyCompactSpace`), or the
Hofmann–Lawson space. Let $L=(0,1)$.

**Points.** $X=(H\times L)\sqcup Z$ with $Z=\{z_{G,t}: G\subseteq H \text{ finite nonempty},\ t\in(0,1)\}$.
Order pairs by $(G',t')\le(G,t)$ iff $G'\subseteq G$ and $t'\le t$.

**Open sets.** The open sets are the sets $\langle f,\mathcal G\rangle=W_f\cup\{z_{G,t}:(G,t)\in\mathcal G\}$, where:

- $f:H\to[0,1]$ is lower semicontinuous ($\{f>r\}$ is open for every $r$);
- $W_f=\{(h,y):y<f(h)\}$;
- $\mathcal G$ is a down-closed set of pairs such that $(G,t)\in\mathcal G$ implies $f>t$ on $G$.

The map $f\mapsto W_f$ is injective, since $f(h)=\sup\{y:(h,y)\in W_f\}$.

*Topology.* The empty set is $\langle0,\varnothing\rangle$ and $X$ is $\langle1,\text{all pairs}\rangle$. A union is
$\langle\sup f_i,\bigcup\mathcal G_i\rangle$: the supremum is lsc, and $f_i>t$ on $G$ gives $\sup f_i>t$. A finite
intersection is $\langle\min,\bigcap\rangle$. Both new families are down-closed. The trace on $H\times L$ is
$\{W_f\}$, which is exactly the product topology: unions of rectangles $U\times(0,a)$ are the sets $W_f$ with $f$ lsc.
Also $H\times L=\langle1,\varnothing\rangle$ is open.

**(a) Ultraconnected**, hence normal, pseudonormal, collectionwise normal, strongly collectionwise normal, of
dimension at most one, finite-dimensional and weakly infinite-dimensional.

Every two points have a common lower bound $r$ in the specialization order, that is
$r\in\overline{\{p\}}\cap\overline{\{q\}}$. Here $r\in\overline{\{p\}}$ means that every open set containing $r$
contains $p$. Take $r=z_{G\cup G',\max(t,t')}$, where a point $(h,y)$ counts as $G=\{h\}$, $t=y$. Let
$\langle f,\mathcal G\rangle\ni r$. Then the pair of $r$ lies in $\mathcal G$, so by down-closure so do $(G,t)$ and
$(G',t')$. Also $f>\max(t,t')$ on $G\cup G'$, so $f(h)>y$ and $(h,y)\in W_f$. So any two nonempty closed sets meet.
Consequences:

- **Normal and pseudonormal.** Of two disjoint closed sets one is empty, so take $\varnothing$ and $X$.
- **Collectionwise normal.** The members of a discrete family are pairwise disjoint, so at most one is nonempty.
  Take $X$ for it and $\varnothing$ for the others.
- **Strongly collectionwise normal.** Let $R$ be a neighbourhood of the diagonal and $p,q\in X$. With $r$ as above,
  $R\supseteq U\times U$ for some open $U\ni r$, and $U$ contains $p$ and $q$. So $R=X\times X$, and $S=X\times X$
  works.
- **Dimension.** In a finite open cover some member is $X$, by induction from "$U\cup V=X$ implies $U=X$ or $V=X$".
  Shrink to $X$ and $\varnothing$'s, which has order $1$. So $\dim X\le 0$, which gives dim ≤ 1 and finite-dimensional.
- **Weakly infinite-dimensional.** In each pair $(A_n,B_n)$ one set is empty. The partition $L_n=\varnothing$ works,
  taking $U=\varnothing$, $V=X$ or the reverse. Then $\bigcap_n L_n=\varnothing$.

**(b) Core-compact.** It suffices to find, for each basic $U=\langle f,\mathcal G\rangle\ni p$, an open $V\ni p$ with
$V\ll U$.

The fibre fact: for $h'\in H$ and $s<1$, an open set of $H\times L$ containing $(h',s)$ is a set $W_k$ with
$k(h')>s$. So it contains $\{h'\}\times(0,s]$, and indeed $P\times(0,s]$ for the open set $P=\{k>s\}\ni h'$.

Hence $M\ll N$ in $H$ and $s<t$ imply $M\times(0,s)\ll N\times(0,t)$ in $H\times L$. For each $h'\in N$ one cover
member contains $P_{h'}\times(0,s]$. The sets $P_{h'}\cap N$ cover $N$, and finitely many of them cover $M$.

- *Case $p=(h,y)$, $y<f(h)$.* Choose $y<s<t<f(h)$ and $N=\{f>t\}\ni h$. Core-compactness of $H$ gives
  $M\ni h$ with $M\ll N$. Put $V=\langle s1_M,\varnothing\rangle\subseteq U$. The traces on $H\times L$ of a cover
  of $U$ cover $N\times(0,t)\subseteq W_f$, so finitely many members cover $V$.
- *Case $p=z_{F,s}$, $(F,s)\in\mathcal G$, so $f>s$ on $F$.* Choose $s<s'<s''<\min_F f$ and $N=\{f>s''\}\supseteq F$.
  Finite unions preserve $\ll$, so there is $M\supseteq F$ with $M\ll N$. Put
  $V=\langle s'1_M,\downarrow(F,s)\rangle$. This set is open, since $G\subseteq F\subseteq M$ and $t\le s<s'$. It
  lies in $U$, since $\mathcal G$ is down-closed and $s'<f$ on $M$. Given a cover of $U$:
  - Each of the finitely many $z_{G,s}$ with $\varnothing\ne G\subseteq F$ lies in one member, and by down-closure
    that member contains every $z_{G,t}$ with $t\le s$.
  - The part $M\times(0,s')$ is covered by finitely many members, as in the first case.

**(c) $(h_0,y_0)$ has no compact neighbourhood**, so the space is not weakly locally compact, not locally compact
and not locally relatively compact.

Let $K$ be compact with $\operatorname{int}K\supseteq\langle f,\mathcal G\rangle\ni(h_0,y_0)$. Put
$$C=\pi_H(K\cap(H\times L))\ \cup\ \bigcup\{G:z_{G,t}\in K\}.$$

*$C$ is compact.* Given an $H$-open cover $\{N_i\}$ of $C$, let $N$ range over finite unions of the $N_i$. The sets
$\hat O_N=\langle1_N,\{(G,t):G\subseteq N\}\rangle$ are open and cover $K$, since each relevant $G$ is finite and
lies in $C$. We have $\hat O_N\cup\hat O_{N'}\subseteq\hat O_{N\cup N'}$, so $K\subseteq\hat O_{N^*}$ for a single
finite union $N^*$. Then $C\subseteq N^*$.

But $C\supseteq\{f>y_0\}$, an open set containing $h_0$, since $\{f>y_0\}\times\{y_0\}\subseteq W_f\subseteq K$. So $C$
is a compact neighbourhood of $h_0$ in $H$, a contradiction.

**(d) Other verified values.**

- **Not compact:** the sets $\langle c,\{(G,t):t<c\}\rangle$ for $c\in(0,1)$ are open, increasing in $c$, and cover
  $X$, but no one of them is $X$.
- **Not paracompact, not hereditarily paracompact, not shrinking, not fully T₄, not completely normal:** by T1–T4
  below together with (c).
- **T₀:** see the points apart by $H\times L$, by $\langle1,\downarrow(G,t)\rangle$, and by T₀ of $H$.
- **Not T₁:** $z_{\{h\},y}\in\overline{\{(h,y)\}}$.
- **Not hyperconnected** when $H$ has two disjoint nonempty open sets $N_1,N_2$: the sets $\langle1_{N_i},\varnothing\rangle$
  are disjoint. The coded cylinder space has them (recorded, Lean).

## S2. The open extension of the coded cylinder space (example for the "not locally compact" variant)

Let $Y$ be the coded cylinder space and $Y^\triangledown=Y\cup\{p\}$, where the only open set containing $p$ is
the whole space.

- **Core-compact:** recorded, `open-extension-core-compact`.
- **Not locally compact:** recorded, `open-extension-locally-compact`, an iff, and $Y$ is not weakly locally compact.
- **Compact:** recorded. Hence weakly locally compact and locally relatively compact.
- **Fully T₄:** every open cover contains $Y^\triangledown$, since that is the only open set containing $p$. The
  refinement $\{Y^\triangledown\}$ is a point-star refinement.
- **Also:** paracompact, shrinking, strongly collectionwise normal, ultraconnected (recorded), normal.
- **Not hereditarily paracompact:** the subspace $Y$ is not paracompact (recorded).
- **Not completely normal:** by `open-extension-completely-normal`, since $Y$ is not completely normal. If it were,
  it would be normal and T₁, so regular, and regular core-compact spaces are locally compact (B notes).

## Impossibility theorems (no separation axioms)

**Lemma A.** If $D$ is closed, $D\subseteq V$ and $V\ll U$ for open $U$ (or, relatively, $D$ is closed in an open
$U$), then $D$ is compact.

*Proof.* Given a cover of $D$, add $U\setminus D$. This covers $U$, finitely many members cover $V\supseteq D$, and
$U\setminus D$ misses $D$.

**T1. Paracompact + core-compact ⇒ locally relatively compact. Hereditarily paracompact + core-compact ⇒ locally
compact.**

*Proof.* Let $U$ be open and paracompact as a subspace. $U$ is core-compact, since $\ll$ between its open subsets is
the same as in $X$.

1. Refine $\{V\text{ open}:V\ll U\}$ to a locally finite (in $U$) open cover $\mathcal V$.
2. Let $a\in U$, and let $O\ni a$ be open in $U$ and meet only $V_1,\dots,V_n\in\mathcal V$.
3. Each $y\in\operatorname{cl}_UO$ lies in some member, which meets $O$. So
   $\operatorname{cl}_UO\subseteq V_1\cup\dots\cup V_n\subseteq W$, where $W$ is a finite union of sets $\ll U$, so
   $W\ll U$.
4. By Lemma A, $\operatorname{cl}_UO$ is compact. It is a neighbourhood of $a$ inside $U$.

With $U=X$ this gives an open set with compact closure, so the space is locally relatively compact. Applied to every
open $U\ni a$ it gives local compactness. $\blacksquare$

**T2. Fully T₄ + core-compact ⇒ locally relatively compact.** This follows from the recorded
`fully-t4-implies-paracompact` and T1. A direct proof:

1. Take a point-star refinement $\mathcal V$ of $\{V\ll X\}$ and a point-star refinement $\mathcal V'$ of $\mathcal V$.
2. Let $a\in W\in\mathcal V'$, and let $y\in\overline W$. Choose $V'_y\in\mathcal V'$ containing $y$ and
   $z\in V'_y\cap W$.
3. The star $\mathrm{St}(z,\mathcal V')\supseteq W\cup V'_y$ lies in some member of $\mathcal V$, and that member
   contains $a$ and $y$.
4. So $\overline W\subseteq\mathrm{St}(a,\mathcal V)\subseteq V_0\ll X$, and $\overline W$ is compact by Lemma A.
   $\blacksquare$

**T3. Shrinking + core-compact ⇒ locally relatively compact.**

*Proof.* Shrink the cover $\{V:V\ll X\}$ to open sets $W_V$ with $\overline{W_V}\subseteq V$. For
$a\in W_V$, the closure $\overline{W_V}$ is compact by Lemma A. $\blacksquare$

**T4. Completely normal + core-compact ⇒ weakly locally compact.**

1. *Point closures are chains.* Let $b,c\in\overline{\{a\}}$ with $b\notin\overline{\{c\}}$ and
   $c\notin\overline{\{b\}}$. Then $\{b\}$ and $\{c\}$ are separated, so they have disjoint open neighbourhoods. Both
   neighbourhoods contain $a$, a contradiction.
2. *Regularity modulo the point closure.* For open $U\ni a$, let $E'=(X\setminus U)\setminus\overline{\{a\}}$. Then
   $\{a\}$ and $E'$ are separated: $\overline{E'}\subseteq X\setminus U$ does not contain $a$. Disjoint open
   neighbourhoods give an open $O$ with $a\in O\subseteq U$ and $\overline O\subseteq U\cup\overline{\{a\}}$.
3. *Choosing $V_1$.* If some open $V_1\ni a$ misses a point $m\in\overline{\{a\}}$, take it. Otherwise put $V_1=X$.
4. Choose $V_2\ni a$ with $V_2\ll V_1$, and $O$ as in step 2 for $U=V_2$. Put
   $\Sigma=\overline O\cap V_1\setminus V_2$, which lies in $\overline{\{a\}}$.
   - In the case $V_1=X$, every open set containing $a$ contains $\overline{\{a\}}$, so $\Sigma=\varnothing$.
   - In the other case, each $\sigma\in\Sigma$ is comparable with $m$, by step 1. If $\sigma\in\overline{\{m\}}$,
     then $V_1\ni\sigma$ would contain $m$, which is false. So $m\in\overline{\{\sigma\}}$, and every open set
     containing $m$ contains $\Sigma$.
5. Let $K=(\overline O\cap V_1)\cup\{m\}$, omitting $m$ when $\Sigma=\varnothing$. It contains $O\ni a$. Given an
   open cover of $K$:
   - Some member $O_m\ni m$ contains $\Sigma\cup\{m\}$.
   - The traces of the members on $V_1$, together with $V_1\setminus\overline O$, cover $V_1$. So finitely many
     members cover $V_2\cap\overline O=K\cap V_2$.
   - Since $K\setminus V_2\subseteq\Sigma\cup\{m\}$, $K$ is compact. $\blacksquare$

## Final statement

| Third literal with core-compact + not weakly locally compact | Verdict |
|---|---|
| normal, pseudonormal, collectionwise normal, strongly collectionwise normal, dim ≤ 1, finite-dimensional, weakly infinite-dimensional | **space**: $X(H)$ |
| completely normal | **impossible** (T4) |
| shrinking | **impossible** (T3; even with "not locally relatively compact") |
| paracompact | **impossible** (T1; even with "not locally relatively compact") |
| hereditarily paracompact | **impossible** (T1; even with "not locally compact") |
| fully T₄ | **impossible** (T2; even with "not locally relatively compact") |

The variants:

- not locally compact + hereditarily paracompact: **impossible** (T1).
- not locally compact + fully T₄: **space**, the open extension of the coded cylinder space (S2).
- not locally relatively compact + hereditarily paracompact: **impossible** (T1).
- not locally relatively compact + fully T₄: **impossible** (T2).

Nothing in this list remains open. The construction $X(H)$ is introduced in this note and is not yet in Lean. The
theorems T1–T4 are short and unformalised.

```json
[
 {"literals": {"core-compact": true, "weakly-locally-compact": false, "locally-compact": false, "locally-relatively-compact": false, "ultraconnected": true, "normal": true, "pseudonormal": true, "collectionwise-normal": true, "strongly-collectionwise-normal": true, "dim-at-most-one": true, "finite-dimensional": true, "weakly-infinite-dimensional": true, "compact": false, "paracompact": false, "hereditarily-paracompact": false, "shrinking": false, "fully-t4": false, "completely-normal": false, "t0": true, "t1": false, "hyperconnected": false}, "verdict": "space", "statement": "Levelled finite-set hull X(H) of the coded cylinder space H: points H x (0,1) plus z_{G,t} (G finite nonempty, t in (0,1)); open sets W_f ∪ {z_{G,t}: (G,t) in 𝒢} with f lsc, 𝒢 down-closed, f > t on G. It is ultraconnected and core-compact, and (e, y) has no compact neighbourhood.", "confidence": "high"},
 {"literals": {"core-compact": true, "completely-normal": true, "weakly-locally-compact": false}, "verdict": "impossible", "statement": "Completely normal core-compact spaces are weakly locally compact (point closures are chains; closure of O lies in U ∪ cl{a}; add a lower bound m from cl{a} outside V1).", "confidence": "high"},
 {"literals": {"core-compact": true, "shrinking": true, "locally-relatively-compact": false}, "verdict": "impossible", "statement": "Shrink the cover by way-below-X opens; the closures are compact.", "confidence": "high"},
 {"literals": {"core-compact": true, "paracompact": true, "locally-relatively-compact": false}, "verdict": "impossible", "statement": "Locally finite refinement of the way-below-X cover: the closure of a neighbourhood meeting finitely many members is closed in a finite union of sets way below X, hence compact.", "confidence": "high"},
 {"literals": {"core-compact": true, "fully-t4": true, "locally-relatively-compact": false}, "verdict": "impossible", "statement": "Fully T4 implies paracompact (recorded) and then the paracompact theorem; a direct double point-star refinement proof is also given.", "confidence": "high"},
 {"literals": {"core-compact": true, "hereditarily-paracompact": true, "locally-compact": false}, "verdict": "impossible", "statement": "Apply the paracompact argument inside each open subspace U to get a compact neighbourhood inside U.", "confidence": "high"},
 {"literals": {"core-compact": true, "locally-compact": false, "fully-t4": true, "weakly-locally-compact": true, "locally-relatively-compact": true, "compact": true, "paracompact": true, "shrinking": true, "strongly-collectionwise-normal": true, "ultraconnected": true, "normal": true, "hereditarily-paracompact": false, "completely-normal": false}, "verdict": "space", "statement": "The open extension of the coded cylinder space.", "confidence": "high"}
]
```

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
