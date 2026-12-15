# Cluster A: Čech complete / proximal / $k_\omega$ with hemicompactness

Two underlying facts settle the impossible lines, and two spaces settle the rest.

* **Fact 1 (Lemma A).** If $X$ is hemicompact and a point $x$ either (a) lies in a compact set with
  a countable outer neighbourhood base, or (b) is a $W$-point (player I wins Gruenhage's game at $x$),
  then $x$ has a compact neighbourhood. No separation axiom is used.
* **Fact 2.** Without $W$ or point-countable type the conclusion fails even for well-based,
  zero-dimensional, normal $k_{\omega,3}$-spaces: the countable wedge $V$ of copies of $[0,\omega_1]$
  at $\omega_1$ (below). The non-strongly-KC lines for $k_{\omega,3}$ are realised by the same $V$.
* For proximal + not strongly KC: impossible in $T_0$ spaces, realised by $\mathbb Q\times\{0,1\}_{\text{indiscrete}}$
  otherwise.

## Lemmas

Throughout, a hemicompact space has a cofinal sequence of compact sets, which may be taken increasing
($K_n := K_1\cup\dots\cup K_n$). Recorded results used: proximal ⇒ $W$-space and completely regular;
Čech complete ⇒ Tychonoff; $W$ ⇒ Fréchet–Urysohn; $k_{\omega,1}$ + $T_1$ ⇒ hemicompact;
$k_{\omega,3}$ ⇒ $T_1$; hemicompact ⇒ σ-compact; regular + weakly locally compact ⇒ locally compact
and locally relatively compact; locally compact ⇒ core-compact; sober + core-compact ⇒ locally compact.

**Lemma A.** Let $X$ be hemicompact with increasing cofinal compact sets $K_n$, and $x\in X$.

(a) If $x\in C$ with $C$ compact and $W_1\supseteq W_2\supseteq\cdots$ open sets containing $C$ such
that every open set containing $C$ contains some $W_n$, then $x$ has a compact neighbourhood.

(b) If player I has a winning strategy in the $W$-game at $x$, then $x$ has a compact neighbourhood.

*Proof.* Suppose no $K_n$ is a neighbourhood of $x$ (otherwise done).
(a) Then $W_n\not\subseteq K_n$; pick $y_n\in W_n\setminus K_n$ and put $S=C\cup\{y_n:n\}$. $S$ is compact:
given an open cover, finitely many members cover $C$; their union is open $\supseteq C$, so contains some
$W_m$, hence every $y_n$ with $n\ge m$; finitely many more members cover $y_1,\dots,y_{m-1}$. But $S$
lies in no $K_m$, since $y_m\notin K_m$. Contradiction.
(b) Let player II answer each move $U_n$ of I's winning strategy by some $y_n\in U_n\setminus K_n$
(possible since $U_n\not\subseteq K_n$). I wins, so $y_n\to x$, and $\{x\}\cup\{y_n\}$ is compact (the
member of a cover containing $x$ contains a tail). It lies in no $K_m$. Contradiction. $\blacksquare$

(b) generalises the recorded "first countable + hemicompact ⇒ weakly locally compact".

**Lemma B (Čech complete ⇒ point-countable type).** If $X$ is a $G_\delta$, $X=\bigcap_n G_n$, in a
compact Hausdorff $bX$, each $x\in X$ satisfies the hypothesis of Lemma A(a). *Proof.* By regularity of
$bX$ pick open $V_n\ni x$ in $bX$ with $\overline{V_1}\subseteq G_1$ and
$\overline{V_{n+1}}\subseteq V_n\cap G_{n+1}$. Then $C=\bigcap_n\overline{V_n}=\bigcap_n V_n\subseteq X$ is
compact and contains $x$. If $O$ is open in $bX$ with $O\supseteq C$, compactness of the decreasing
closed sets $\overline{V_n}$ gives $\overline{V_n}\subseteq O$ for some $n$. So for $U=O\cap X$ open in $X$
with $C\subseteq U$, $W_n:=V_n\cap X\subseteq U$, and the $W_n$ decrease. $\blacksquare$

**Lemma C ($k_{\omega,3}$ ⇒ Hausdorff, indeed normal).** Let $X$ carry the weak topology of increasing
compact Hausdorff $K_n$. For $m\ge n$, $K_n$ is compact in the Hausdorff $K_m$, hence closed there; for
$m<n$, $K_n\cap K_m=K_m$; so each $K_n$ is closed in $X$. Given disjoint closed $F,G\subseteq X$ (points
are closed by the recorded $T_1$ result), build open $A_n,B_n\subseteq K_n$ (starting in the normal
space $K_1$) with $\overline{A_n}\cap\overline{B_n}=\varnothing$, $\overline{A_n}\cap G=\varnothing=\overline{B_n}\cap F$,
$F\cap K_n\subseteq A_n$, $G\cap K_n\subseteq B_n$, $A_{n+1}\cap K_n=A_n$, $B_{n+1}\cap K_n=B_n$: by
normality of $K_{n+1}$ take open $P\supseteq\overline{A_n}\cup(F\cap K_{n+1})$,
$Q\supseteq\overline{B_n}\cup(G\cap K_{n+1})$ with disjoint closures (the two closed sets are disjoint),
and set $A_{n+1}=P\setminus(K_n\setminus A_n)$, $B_{n+1}=Q\setminus(K_n\setminus B_n)$ (open, since
$K_n$ is closed in $K_{n+1}$). Then $A=\bigcup A_n$, $B=\bigcup B_n$ have open traces on every $K_m$, so
are open, disjoint, and separate $F$ and $G$. This is the standard fact that a $k_\omega$-space is
normal (Franklin–Smith Thomas' survey of $k_\omega$-spaces; not checked in a reference copy here).
$\blacksquare$

**Lemma D (regular $k_{\omega,1}$ ⇒ hemicompact).** For regular $X$ the Kolmogorov quotient
$q:X\to X_0$ is open, $X_0$ is $T_3$ (so $T_1$), and every open set of $X$ is $q$-saturated, so
$q^{-1}(L)$ is compact for compact $L$. If $K_n$ witness $k_{\omega,1}$ for $X$, then $q(K_n)$ witness it
for $X_0$ (if $A\cap q(K_n)$ is closed for all $n$, then $q^{-1}(A)\cap K_n$ is closed in $K_n$, so
$q^{-1}(A)$ is closed and $A$ is closed). By the recorded $T_1$ theorem $X_0$ is hemicompact with
cofinal $L_m$; then $q^{-1}(L_m)$ are compact and cofinal in $X$. $\blacksquare$ (Only needed for
proximal + $k_{\omega,1}$; for Čech complete spaces, which are $T_1$, the recorded theorem suffices.)

**Lemma E (Hausdorff sequential ⇒ strongly KC).** If $C$ is countably compact and $c_n\in C$,
$c_n\to z$, then $(c_n)$ has a cluster point in $C$; in a Hausdorff space the only cluster point of a
convergent sequence is its limit, so $z\in C$. Thus $C$ is sequentially closed, hence closed. $\blacksquare$

## Settled lines

### 1. Čech complete + hemicompact + not (locally compact / locally relatively compact / σ-locally compact / weakly locally compact / core-compact): **impossible**

**Theorem.** Every Čech complete hemicompact space is weakly locally compact (Lemmas A(a), B); minimal
combination: cech-complete, hemicompact, not weakly-locally-compact. Being Tychonoff it is then locally
compact and locally relatively compact (regular + weakly LC), hence core-compact, and σ-locally
compact (hemicompact ⇒ σ-compact). So all five thirds are impossible. (Consequence: a Čech complete
space is hemicompact iff it is σ-locally compact; the converse is the recorded weakly LC + σ-compact ⇒
hemicompact.)

### 2. Same with $k_{\omega,1}$ or $k_{\omega,3}$ in place of hemicompact: **impossible**

Čech complete ⇒ $T_1$, and $k_{\omega,1}$ + $T_1$ ⇒ hemicompact (recorded); $k_{\omega,3}$ ⇒ $k_{\omega,1}$
(recorded). Reduce to line 1.

### 3. Proximal + hemicompact (or $k_{\omega,1}$, $k_{\omega,3}$) + one of the five: **impossible**

**Theorem.** Every hemicompact $W$-space is weakly locally compact (Lemma A(b)); minimal combination:
w-space, hemicompact, not weakly-locally-compact. Proximal ⇒ $W$ and completely regular, so a proximal
hemicompact space is weakly LC, then locally compact, locally relatively compact, core-compact and
σ-locally compact. For $k_{\omega,1}$: proximal ⇒ regular, and regular $k_{\omega,1}$ ⇒ hemicompact
(Lemma D; minimal: regular, k-omega-1-space, not hemicompact). $k_{\omega,3}$ ⇒ $k_{\omega,1}$.
Non-$T_0$ proximal spaces are covered: nothing above used $T_0$.

### 4. $k_{\omega,3}$ + $W$-space + one of the five: **impossible**

$k_{\omega,3}$ ⇒ $T_1$ ⇒ hemicompact (recorded), so weakly LC by Lemma A(b); $k_{\omega,3}$ ⇒ Hausdorff
(Lemma C; minimal: k-omega-3-space, not t2), and Hausdorff weakly LC ⇒ regular ⇒ locally compact,
locally relatively compact, core-compact; σ-locally compact as before.

### 5a. Hemicompact + $W$-space + not σ-locally compact / not weakly locally compact: **impossible**

Lemma A(b) directly; σ-LC = σ-compact + weakly LC and hemicompact ⇒ σ-compact.

### 5b. Hemicompact + well-based + not σ-LC / not weakly LC: **space** $V$

**The space $V$** (countable wedge of $[0,\omega_1]$ at $\omega_1$). Let $V$ be the quotient of
$\omega\times[0,\omega_1]$ obtained by collapsing $\omega\times\{\omega_1\}$ to one point $p$. Write
$[0,\omega_1]_n$ for the image of the $n$th copy. A set is open iff its trace on every copy is open.
Since a countable set of countable ordinals is bounded, the sets
$U_\alpha=\{p\}\cup\bigcup_n(\alpha,\omega_1)_n$ ($\alpha<\omega_1$) form a neighbourhood base at $p$,
well-ordered by reverse inclusion; each $U_\alpha$ is clopen (its complement $\bigcup_n[0,\alpha]_n$ has
open traces and avoids $p$). Each $[0,\omega_1)_n$ is an open subspace homeomorphic to $\omega_1$.

Proofs of the values:
* **Hausdorff, regular, zero-dimensional:** a closed $F\not\ni p$ meets copy $n$ in a closed set
  missing $\omega_1$, bounded by some $\alpha_n$; with $\alpha=\sup\alpha_n$, $U_\alpha$ is a clopen
  neighbourhood of $p$ missing $F$. Other points live in the open ordinal subspaces.
* **Hemicompact, $k_{\omega,3}$:** $K_N=\bigcup_{n<N}[0,\omega_1]_n$ are compact Hausdorff. If a compact
  $K$ met infinitely many copies off $p$, choose $y_k\in K$ in distinct copies; $\{y_k\}$ is bounded
  below $\omega_1$ in every copy, so some $U_\beta$ misses it, and it is closed discrete (every subset has
  finite, hence closed, trace on each copy): impossible in a compact set. So $K\subseteq K_N$ for some
  $N$. Weak topology: if $A$ has closed trace on every $K_N$ and $p\notin A$, then $A\cap[0,\omega_1]_n$
  is bounded by some $\alpha_n<\omega_1$ and $U_{\sup\alpha_n}$ misses $A$; so $A$ is closed.
* **Well-based:** at $p$ by the $U_\alpha$; at ordinal points the usual well-ordered bases.
* **Not weakly locally compact** (so not locally compact, not locally relatively compact, not
  σ-locally compact, not core-compact, the last since Hausdorff ⇒ sober and sober + core-compact ⇒
  locally compact): a compact neighbourhood of $p$ contains some $U_\alpha$, which meets every copy off
  $p$, but compact sets lie in some $K_N$.
* **Not strongly KC:** $[0,\omega_1)_0$ is countably compact with $p$ in its closure.
* **Not limit point compact, not countably compact, not compact:** the set $\{0_n:n\in\omega\}$ of
  bottom points is infinite and closed discrete.
* **Not pseudocompact:** $f(0_n)=n$, $f=0$ elsewhere is continuous ($0_n$ is isolated and $f=0$ on
  $U_0$).
* Also easily: σ-compact, Lindelöf, paracompact, normal (Lemma C), scattered, $|V|=\aleph_1$, not
  separable, not first countable, not $W$, not Fréchet–Urysohn, not sequential ($V\setminus\{p\}$ is
  sequentially closed, since every sequence off $p$ is bounded below $\omega_1$ in each copy, but not
  closed), not countably tight, not Čech complete and not proximal (by lines 1 and 3).

If a binary-operator construction is preferred for line 6 only (not 5b), the disjoint sum
$[0,\omega_1]\sqcup$ sequential fan also works there, but it is not well-based; $V$ covers both.

### 6. $k_{\omega,3}$ + not strongly KC + not (limit point compact / locally compact / compact / core-compact / countably compact / pseudocompact): **space** $V$

All values proved above. (Hausdorff sequential spaces are strongly KC (Lemma E), so any example must
fail sequentiality; $V$ does.)

### 7. Proximal + not strongly KC + not (core-compact / locally compact / weakly locally compact): **space** $\mathbb Q\times I_2$; impossible in $T_0$ spaces

**Theorem.** Every proximal $T_0$ space is strongly KC: proximal ⇒ completely regular, so $T_0$ gives
Hausdorff; proximal ⇒ $W$ ⇒ Fréchet–Urysohn ⇒ sequential; Lemma E. (Minimal: t2, sequential, not
strongly-kc; and proximal, t0, not strongly-kc.)

**Space.** $\mathbb Q\times I_2$, the product of the rationals and the two-point indiscrete space
(product operator on `rationals` and `indiscrete-pair`; not yet a recorded space). It is
pseudometrizable ($d((q,a),(r,b))=|q-r|$), hence proximal (recorded). Singletons are compact and not
closed, so it is not KC, not strongly KC. Its open sets are exactly $U\times I_2$, $U$ open in
$\mathbb Q$, so its lattice of open sets is that of $\mathbb Q$; core-compactness depends only on this
lattice and $\mathbb Q$ (Hausdorff, not locally compact) is not core-compact; so it is not core-compact,
hence not locally compact. Not weakly locally compact: the projection to $\mathbb Q$ is open and
continuous, so would carry a compact neighbourhood to one. Also: second countable, first countable,
$W$, regular, normal, Lindelöf, separable, not $T_0$, not hemicompact, not σ-compact, not Čech
complete (not $T_1$).

```json
[
  {"literals": {"cech-complete": true, "hemicompact": true, "weakly-locally-compact": false}, "verdict": "impossible", "statement": "Every Čech complete hemicompact space is weakly locally compact (hence locally compact, locally relatively compact, core-compact and σ-locally compact), via point-countable type.", "confidence": "high"},
  {"literals": {"w-space": true, "hemicompact": true, "weakly-locally-compact": false}, "verdict": "impossible", "statement": "Every hemicompact W-space is weakly locally compact (no separation axiom needed); generalises the first countable case.", "confidence": "high"},
  {"literals": {"regular": true, "k-omega-1-space": true, "hemicompact": false}, "verdict": "impossible", "statement": "Every regular k_{ω,1}-space is hemicompact (pass to the Kolmogorov quotient).", "confidence": "high"},
  {"literals": {"k-omega-3-space": true, "t2": false}, "verdict": "impossible", "statement": "Every k_{ω,3}-space is Hausdorff (indeed normal).", "confidence": "high"},
  {"literals": {"t2": true, "sequential": true, "strongly-kc": false}, "verdict": "impossible", "statement": "Every sequential Hausdorff space is strongly KC.", "confidence": "high"},
  {"literals": {"proximal": true, "t0": true, "strongly-kc": false}, "verdict": "impossible", "statement": "Every proximal T0 space is strongly KC (Hausdorff and Fréchet–Urysohn).", "confidence": "high"},
  {"literals": {"hemicompact": true, "k-omega-3-space": true, "k-omega-1-space": true, "well-based": true, "t2": true, "regular": true, "normal": true, "zero-dimensional": true, "paracompact": true, "lindelof": true, "scattered": true, "weakly-locally-compact": false, "locally-compact": false, "locally-relatively-compact": false, "sigma-locally-compact": false, "core-compact": false, "strongly-kc": false, "compact": false, "countably-compact": false, "limit-point-compact": false, "pseudocompact": false, "separable": false, "first-countable": false, "w-space": false, "frechet-urysohn": false, "sequential": false, "countable-tightness": false, "cech-complete": false, "proximal": false}, "verdict": "space", "statement": "Countable wedge of [0, ω_1] at ω_1 (quotient of ω × [0, ω_1] collapsing ω × {ω_1}).", "confidence": "high"},
  {"literals": {"proximal": true, "pseudometrizable": true, "second-countable": true, "first-countable": true, "w-space": true, "regular": true, "normal": true, "lindelof": true, "separable": true, "t0": false, "kc-space": false, "strongly-kc": false, "core-compact": false, "locally-compact": false, "weakly-locally-compact": false, "locally-relatively-compact": false, "hemicompact": false, "cech-complete": false}, "verdict": "space", "statement": "Rationals × two-point indiscrete space.", "confidence": "high"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
