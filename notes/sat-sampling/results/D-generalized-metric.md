# Cluster D (generalized metric spaces): results

Conventions: $X$ denotes a space; $d$ a symmetric distance; $B(x,r)=\{y:d(x,y)<r\}$.
In a semimetrizable space the balls are neighbourhoods (not necessarily open); in a symmetrizable
space they only test openness.

Five facts settle most of the cluster:

* **(F1) The butterfly space is monotonically normal and semimetrizable** (both unknown in the data).
  It also lacks every "nice" property listed: it is not metrizable, developable, a Moore space or locally
  metrizable, has no σ-locally finite base or $k$-network, is not an $\aleph$-space, and does not embed in a $W$-group.
* **(F2) Separable subspaces of topological $W$-groups are pseudometrizable.** So the butterfly and the
  Sorgenfrey line do not embed in $W$-groups.
* **(F3) Semimetrizable + normal ⇒ perfectly normal; semimetrizable + collectionwise normal ⇒ paracompact.**
* **(F4) Hausdorff + symmetrizable + Fréchet–Urysohn ⇒ semimetrizable**, so in particular first countable.
  So the Sorgenfrey line (which is monotonically normal) is not symmetrizable.
* **(F5) The space $Y=(\omega\times\omega_1)\cup\{\infty\}$** (defined in §5) is proximal, monotonically normal and a $W$-space.
  It has a $G_\delta$-diagonal but is not first countable.

---

## 1. The butterfly space `butterfly-space`: monotonically normal and semimetrizable

Notation is that of the space page: $H$ is the open upper half-plane and $L$ the axis. $W_\varepsilon(x)$ is the set of
$(a,b)$ with $|a-x|<\varepsilon$ and $b<\varepsilon|a-x|$, and $B_\varepsilon(x)=\{(x,0)\}\cup W_\varepsilon(x)$.
The following are recorded and used below: the bow-ties are open; $H$ is an open
subspace with the Euclidean topology; the space is regular, Hausdorff, hereditarily Lindelöf, paracompact,
separable, first countable and not second countable, hence not metrizable.

**Semimetrizable.** We use the page's characterisation: $T_1$, plus symmetric countable neighbourhood bases.
* For $p=(x,0)$ put $B_n(p)=B_{1/n}(x)$.
* For $q=(c,e)\in H$ put
$B_n(q)=\{q'\in H:|q'-q|<1/n\}\cup\{(x,0): q\in B_{1/n}(x)\}$.

Symmetry:
* For two points of $H$ the relation is Euclidean distance below $1/n$, which is symmetric.
* For two axis points, $(a,0)\in B_{1/n}(x)$ iff $|a-x|<1/n$, which is symmetric.
* For mixed pairs it holds by definition.

Bases:
* At axis points the $B_n$ are the bow-ties.
* At $q=(c,e)$, the axis part needs $e<|c-x|/n<1/n^2$, so it is empty once $n^2>1/e$. For such $n$ (with also $1/n<e$), $B_n(q)$ is a Euclidean disc inside $H$. These discs form a base at $q$.

**Monotonically normal.** Choose:
* for $p=(x,0)\in U$: some $\varepsilon=\varepsilon(p,U)\in(0,1]$ with $B_\varepsilon(x)\subseteq U$, and put $\mu(p,U)=B_{\varepsilon/4}(x)$;
* for $q=(c,e)\in U\cap H$: some $r=r(q,U)\in(0,e]$ with the open disc $D(q,r)\subseteq U$, and put $\mu(q,U)=D(q,r/2)$. This set is open, since $H$ is open with its Euclidean topology.

Suppose $\mu(s,U)\cap\mu(t,V)\neq\varnothing$. We show $s\in V$ or $t\in U$.

* *Both in $H$.* Then $|s-t|<(r_s+r_t)/2\le\max(r_s,r_t)$. If $r_s\ge r_t$ then $t\in D(s,r_s)\subseteq U$; otherwise $s\in V$.
* *Both on the axis,* $s=(x,0)$ and $t=(a,0)$. Every point of $B_{\delta}(x)$ has first coordinate within $\delta$ of $x$.
  So $|x-a|<(\varepsilon_s+\varepsilon_t)/4<\max(\varepsilon_s,\varepsilon_t)$. If $\varepsilon_s$ is the larger, then $(a,0)\in B_{\varepsilon_s}(x)\subseteq U$, and symmetrically otherwise.
* *Mixed,* $s=(x,0)$ with $\delta=\varepsilon/4$, and $t=q=(c,e)$ with disc radius $\rho=r/2\le e/2$.
  Let $z=(z_1,z_2)$ be a common point. Since $z\in D(q,\rho)$ we have $z_2>e/2>0$, so $z\in W_\delta(x)$. Put $\tau=|z_1-x|$; then $0<\tau<\delta$ and $z_2<\delta\tau$.
  Hence $e<2z_2<2\delta\tau$ and $|c-z_1|<\rho\le e/2<\delta\tau$. Using $\delta\le 1/4$:
  * $|c-x|\le(1+\delta)\tau<\tfrac54\delta<\varepsilon$;
  * $|c-x|\ge(1-\delta)\tau\ge\tau/2$, so $e<2\delta\tau\le4\delta|c-x|=\varepsilon|c-x|$.

  So $q\in W_\varepsilon(x)\subseteq U$.

The space is $T_1$, so it is monotonically normal. $\blacksquare$

**No σ-locally finite $k$-network (so not an $\aleph$-space).** Suppose $\mathcal N=\bigcup_n\mathcal N_n$ is a σ-locally finite $k$-network.
We may assume its members are closed: by regularity, closures of a σ-locally finite $k$-network form one. We may also assume $\mathcal N_n$ increases with $n$.

*Step 1 (general: first countable, closed, increasing levels).* For $x\in U$ open put
$F_n(x,U)=\bigcup\{N\in\mathcal N_n: x\in N\subseteq U\}$. Some $F_m(x,U)$ is a neighbourhood of $x$. Proof:
* Otherwise, take a decreasing base $V_k\subseteq U$ at $x$ and pick $x_k\in V_k\setminus F_k(x,U)$.
* $K=\{x\}\cup\{x_k\}$ is compact and $K\subseteq U$. So finitely many members of $\mathcal N$ cover $K$ inside $U$, and one of them, $N$, contains infinitely many $x_k$.
* $N$ is closed, so $x\in N$. Say $N\in\mathcal N_j$. Then $N\subseteq F_k(x,U)$ for $k\ge j$, which contradicts the choice of the $x_k$ with $k\ge j$ in $N$.

*Step 2 (butterfly).* For each $x\in\mathbb R$ apply Step 1 to $p_x=(x,0)$ and $U=B_1(x)$. This gives $m_x$.
* One value $m$ occurs for an uncountable $S\subseteq\mathbb R$.
* Take a condensation point $x^*$ of $S$. The point $(x^*,0)$ has a neighbourhood $O$ meeting only finitely many members of $\mathcal N_m$; call them $\mathcal A$. $O$ contains a bow-tie, so it contains $(x,0)$ for uncountably many $x\in S$.
* For such $x$ the family $\mathcal S_x=\{N\in\mathcal N_m:p_x\in N\subseteq B_1(x)\}$ is contained in $\mathcal A$. So a single $\mathcal S$ equals $\mathcal S_x$ for all $x$ in an uncountable $S'$.
* As on the page's second-countability proof, take $x\in S'$ that is a limit from the right of $S'$. Then $\bigcup\mathcal S$ is a neighbourhood of $(x,0)$, so it contains some $B_\delta(x)$.
* Take $y\in S'$ with $x<y<x+\delta$ and $t=\delta(y-x)/2$. Then $(y,t)\in W_\delta(x)\subseteq\bigcup\mathcal S=\bigcup\mathcal S_y\subseteq B_1(y)$. But $(y,t)\notin B_1(y)$, a contradiction. $\blacksquare$

**Other values.**
* Not developable and not Moore: it is recorded. It also follows from paracompact Moore ⇒ metrizable.
* No σ-locally finite base: it is regular and not metrizable (Nagata–Smirnov).
* Not pseudometrizable: it is $T_0$ and not metrizable.
* Not locally metrizable: every neighbourhood of $(x,0)$ contains a bow-tie $B_\varepsilon(x)$.
  The bow-tie is separable (every nonempty open subset meets $H$ in a Euclidean-open set). The page's second-countability argument, run inside $B_\varepsilon(x)$ with $\varepsilon$ in place of 1, shows that it is not second countable. Hence it is not metrizable.
* Does not embed in a $W$-group: by (F2), since it is separable and not metrizable.
* Already recorded and consistent: hereditarily paracompact, perfectly normal, σ-space (countable network), $W$-space, shrinking, fully normal.

## 2. (F2) Separable subspaces of $W$-groups are pseudometrizable

*Lemma.* A countable $W$-space is first countable.
* Fix a winning strategy $\sigma$ at $x$. There are only countably many finite plays, so the moves $\sigma(p)$ form a countable family.
* If some open $W\ni x$ contained none of them, the second player could always reply $x_n\in\sigma(p_n)\setminus W$. That play never enters $W$, so it does not converge to $x$, which is a contradiction.
* So the moves $\sigma(p)$ form a countable neighbourhood base at $x$.

*Theorem.* Let $X\subseteq G$, where $G$ is a topological group and a $W$-space, and let $D\subseteq X$ be countable and dense.
* The subgroup $H$ generated by $D$ is countable and is a $W$-space (subspaces of $W$-spaces are $W$-spaces). By the lemma it is first countable, at $e$ and hence everywhere.
* Let $(U_n\cap H)$ be a base at $e$ in $H$, with $U_n$ open in $G$.
* The closure $\overline H$ is a subgroup and is first countable at $e$. Given an open $V\ni e$, pick an open $W\ni e$ with $\overline W\subseteq V$ (topological groups are regular in this sense), and $n$ with $U_n\cap H\subseteq W$. Then $U_n\cap\overline H\subseteq\overline{U_n\cap H}\subseteq\overline W\subseteq V$.
* A first countable topological group is pseudometrizable (Birkhoff–Kakutani; no $T_0$ needed for the pseudometric version).
* Hence $X\subseteq\overline D\subseteq\overline H$ is pseudometrizable. $\blacksquare$

This is consistent with the data: separable Corson compacta are metrizable, and separable proximal spaces are second countable.

## 3. (F3) Semimetrizable spaces are semi-stratifiable

For closed $C$ put $O_n(C)=\operatorname{int}\{x:d(x,C)<1/n\}$.
* $C\subseteq O_n(C)$, because balls are neighbourhoods.
* $\bigcap_nO_n(C)\subseteq\{x:d(x,C)=0\}=\overline C=C$.
* $O_n(C)$ is monotone in $C$.

So with $U_n=X\setminus O_n(X\setminus U)$ the space is semi-stratifiable.

* **Semimetrizable + normal ⇒ perfectly normal**, since every closed set is $G_\delta$.
* **Semi-stratifiable ⇒ subparacompact.**
  * Well-order an open cover $(U_\alpha)$ and put $F_{n,\alpha}=(U_\alpha)_n\setminus\bigcup_{\beta<\alpha}U_\beta$. These sets are closed.
  * The sets $F_{n,\alpha}$ cover: for $x$, take the least $\alpha$ with $x\in U_\alpha$; then $x\in(U_\alpha)_n$ for some $n$, so $x\in F_{n,\alpha}$.
  * Each level is discrete. With $V=\bigcup_{\beta<\alpha}U_\beta$, monotonicity gives $\bigcup_{\beta<\alpha}(U_\beta)_n\subseteq V_n$, which is closed and misses $x$. So $U_\alpha\setminus V_n$ is a neighbourhood of $x$ meeting only $F_{n,\alpha}$.
* **Collectionwise normal + subparacompact + $T_1$ ⇒ paracompact.**
  * Expand each discrete closed family to a discrete open family inside the cover members. Collectionwise normality gives disjoint open sets $V_s\supseteq F_s$. Normality gives an open $W$ with $\bigcup F_s\subseteq W\subseteq\overline W\subseteq\bigcup V_s$. Take $V_s\cap W\cap U_s$.
  * This gives a σ-discrete open refinement, so the space is paracompact by Michael's theorem (normal $T_1$ spaces are regular).
* **Hence semimetrizable + hereditarily collectionwise normal ⇒ hereditarily paracompact**, since semimetrizability is hereditary.

## 4. (F4) Symmetrizable Fréchet Hausdorff spaces are semimetrizable

*Convergence.* In a Hausdorff symmetrizable space, $x_k\to x$ implies $d(x_k,x)\to0$.
* Otherwise a subsequence with distinct terms $\ne x$ has $d(x_k,x)\ge r$. Call its set of terms $A$.
* $A\cup\{x\}$ is compact, hence closed.
* $X\setminus A$ is open: its points outside $A\cup\{x\}$ have balls inside the open set $X\setminus(A\cup\{x\})$, and $B(x,r)\cap A=\varnothing$.
* So $A$ is closed, which contradicts $x_k\to x$.

*Theorem.* If the space is also Fréchet–Urysohn, each ball $B(x,1/n)$ is a neighbourhood of $x$.
* Otherwise a sequence from $X\setminus B(x,1/n)$ converges to $x$, which contradicts the convergence fact.
* So the space is semimetrizable, and in particular first countable.

Monotone normality operators:
* **Sorgenfrey line:** $\mu(x,U)=[x,x+\varepsilon/2)$ where $[x,x+\varepsilon)\subseteq U$. If $x<y$ and the sets meet, then $y\in[x,x+\varepsilon_x)\subseteq U$.
* **Michael line:** $\{p\}$ at irrationals, and half-radius intervals at rationals.

Both are first countable and not semimetrizable (recorded), so by (F4) they are not symmetrizable.

## 5. (F5) The space $Y$

$Y=(\omega\times\omega_1)\cup\{\infty\}$. The points $(n,\alpha)$ are isolated. The basic neighbourhoods of $\infty$ are
$N_{F,G}=\{\infty\}\cup\{(n,\alpha):n\notin F,\alpha\notin G\}$, for finite $F\subseteq\omega$ and finite $G\subseteq\omega_1$.
This is the subspace $(\omega\times\omega_1)\cup\{(\omega,\infty)\}$ of $(\omega+1)\times A(\omega_1)$, where $A(\omega_1)$ is the one-point compactification of the discrete space $\omega_1$. So $Y$ is Tychonoff.

* **Monotonically normal.** Every $T_1$ space with at most one non-isolated point is: put $\mu(x,U)=\{x\}$ for isolated $x$ and $\mu(\infty,U)=U$, and check the three cases.
* **Proximal.** Use the uniformity with base $E_{F,G}=\Delta\cup N_{F,G}^2$.
  * It is a uniformity: $E\circ E=E$, and $E_{F,G}\cap E_{F',G'}=E_{F\cup F',G\cup G'}$. It induces the topology: $E[(n,\alpha)]=\{(n,\alpha)\}$ when $n\in F$, and $E[\infty]=N_{F,G}$.
  * Strategy: in round $n$ play $E_{F_n,G_n}$, where $F_n=\{0,\dots,n\}\cup\{\text{first coordinates of }x_k,\ k<n\}$ and $G_n=\{\text{second coordinates of }x_k,\ k<n\}$.
  * Suppose some $x_n\notin N_{F_n,G_n}$. Then the play is constant from that point and converges.
  * Otherwise every non-$\infty$ term has first coordinate $>n$, and the terms are pairwise distinct. So the play converges to $\infty$.
* **$W$-space and Fréchet.** These follow from recorded theorems: proximal ⇒ $W$ ⇒ Fréchet–Urysohn.
* **Not first countable.** Countably many $N_{F_k,G_k}$ use countably many second coordinates. Pick $\beta$ outside them. Then $(n,\beta)\in N_{F_k,G_k}\setminus N_{\varnothing,\{\beta\}}$ for large $n$, so no $N_{F_k,G_k}$ lies inside $N_{\varnothing,\{\beta\}}$.
* **$G_\delta$-diagonal.** $Y$ is submetrizable via the continuous injection $f(n,\alpha)=(\frac1{n+1},\frac{g(\alpha)}{n+1})$, $f(\infty)=(0,0)$, where $g:\omega_1\to(0,1)$ is injective. Continuity at $\infty$: $|f(n,\alpha)|\le2/(n+1)$. $G_\delta$ points follow.
* **Not semimetrizable, not symmetrizable, not well-based.**
  * Not semimetrizable: it is not first countable.
  * Not symmetrizable: by (F4).
  * Not well-based: a well-ordered base at a $G_\delta$ point $x$ has countable cofinality or a least element. Otherwise a countable intersection of neighbourhoods would contain a base member, making $x$ isolated. Either way $x$ would have countable character.
* **Not core-compact, not locally compact.**
  * Every open $V\ni\infty$ contains $S=\{(n,\beta):n\notin F\}$ for some $\beta$ and finite $F$.
  * Cover $Y$ by $Y\setminus S$, which is open since $N_{\varnothing,\{\beta\}}\subseteq Y\setminus S$, together with the singletons of $S$. No finite subfamily covers $V$.
* **Further values.**
  * Embeds in a $W$-group: $(\omega+1)\times A(\omega_1)$ is Corson compact.
  * Hereditarily paracompact: for any cover, take a member containing $\infty$ together with the singletons of the points outside it.
  * Cardinality $\aleph_1$; not separable; not Lindelöf.

## 6. Constructions for the Baire and cardinality combinations

* **$P=\text{butterfly}\times\mathbb Q$.**
  * Semimetrizable: use $\max(d_1,d_2)$; product balls form bases.
  * Not developable: it contains a closed copy of the butterfly. For the same reason it has no σ-locally finite $k$-network (regular). Both properties pass to closed subspaces.
  * Meagre in itself: it is the union of the closed nowhere dense sets $X\times\{q\}$.
  * Hence not Baire, not of second category, and not strongly Choquet (strongly Choquet ⇒ Baire).
  * Cardinality $\mathfrak c$.
* **$Q=\text{butterfly}\times D$, with $D$ discrete of cardinality $2^{\mathfrak c}$.** It is semimetrizable, not developable, has no σ-locally finite $k$-network, and has cardinality $2^{\mathfrak c}\neq\mathfrak c$. It is Baire.

## 7. Settlement of each combination

**MN + semimetrizable + …**

| Third value | Verdict |
|---|---|
| not metrizable, pseudometrizable, Moore space, developable, aleph-space; no σ-locally finite base or $k$-network; not embeddable in a $W$-group; not locally metrizable | space: butterfly |
| not perfectly normal | impossible: semimetrizable + normal ⇒ perfectly normal (F3) |
| not hereditarily paracompact | impossible: MN ⇒ hereditarily CWN, then (F3) |
| not σ-space | impossible, **medium confidence**: relies on literature (see below) |

For the σ-space row:
* Monotonically normal semi-stratifiable spaces are stratifiable (Heath–Lutzer–Zenor). Proof: given a semi-stratification $U_n$, the sets $\bigcup_{x\in U_n}\mu(x,U)$, with $\mu$ monotone, have closures inside $U$, because $\mu(y,X\setminus U_n)$ separates.
* Stratifiable spaces are σ-spaces (Heath). I did not reconstruct this proof.

**MN + symmetrizable + …**

| Third value | Verdict |
|---|---|
| not aleph-space; no σ-locally finite $k$-network | space: butterfly |
| not perfectly normal, not σ-space, not $G_\delta$ space, not hereditarily paracompact | open (see below) |

For the open rows:
* The Arens space $S_2$ is MN (put $\mu(\infty,V)\ni x_n$ whenever it contains a point of $x_n$'s sequence) and symmetrizable. But it is countable, so it does not help.
* I could not show that symmetrizable spaces are semi-stratifiable or subparacompact. I may recall a theorem by Burke that symmetrizable spaces are subparacompact, but I have not verified it. If it holds, collectionwise normal + symmetrizable ⇒ paracompact, which kills the hereditarily paracompact row and the HCWN line below.
* A non-perfect example would have to be non-first-countable. I found no construction.

**MN + not-symmetrizable + Fréchet, $W$-space, weakly first countable or sequential:** space, the Sorgenfrey line (MN by §4, not symmetrizable by (F4)). The Michael line also works. $Y$ covers Fréchet, $W$-space and sequential.

**Not-embeds-in-$W$-group + semimetrizable + normal, pseudonormal, CWN, completely normal, fully normal or shrinking:** space, the butterfly.

**Not-embeds + MN + $W$-space or first countable:** space, the butterfly (also the Sorgenfrey line, which is separable and not metrizable).

**Hereditarily CWN + not hereditarily paracompact:**
* with semimetrizable: impossible (F3);
* with symmetrizable: open (as above).

**Semimetrizable + not developable (or no σ-locally finite $k$-network) + …:**
* not Baire, not second category, not strongly Choquet: space $P$;
* not cardinality $\mathfrak c$: space $Q$.

**Proximal + not-symmetrizable + …** (gdelta-diagonal, MN, not locally compact, not core-compact): space $Y$.

**$G_\delta$-diagonal + proximal + …** (not semimetrizable, not first countable, not well-based): space $Y$.

**$G_\delta$-diagonal + $W$-space + not first countable:** space $Y$.

**Proximal + semimetrizable + not locally metrizable:** open. What I found:
* A compact (hence locally compact) Hausdorff semimetrizable space is metrizable: it has a $G_\delta$-diagonal (§1-type argument, using $W_n=\bigcup_x(\operatorname{int}B(x,1/n))^2$ and Hausdorffness), and compact + $G_\delta$-diagonal ⇒ metrizable. So locally compact examples fail.
* Separable examples fail: separable proximal spaces are second countable.
* The natural route is to prove proximal + semimetrizable ⇒ developable, then use Bell's theorem (proximal ⇒ collectionwise normal) and Bing's metrization theorem. I could not get the countable families that the separable proof uses.

**Pair: not-embeds + proximal:** open. Separable proximal spaces are metrizable. Corson compacta, metric spaces, $\omega_1$ and $Y$ all embed. I do not know the literature status.

```json
[
 {"literals": {"semimetrizable": true, "normal": true, "perfectly-normal": false}, "verdict": "impossible", "statement": "Semimetrizable normal spaces are perfectly normal (semimetrizable spaces are semi-stratifiable, so closed sets are G-delta).", "confidence": "high"},
 {"literals": {"semimetrizable": true, "collectionwise-normal": true, "paracompact": false}, "verdict": "impossible", "statement": "Collectionwise normal semimetrizable spaces are paracompact (semi-stratifiable implies subparacompact; CWN + subparacompact + T1 implies paracompact).", "confidence": "high"},
 {"literals": {"semimetrizable": true, "hereditarily-collectionwise-normal": true, "hereditarily-paracompact": false}, "verdict": "impossible", "statement": "Hereditarily collectionwise normal semimetrizable spaces are hereditarily paracompact.", "confidence": "high"},
 {"literals": {"monotonically-normal": true, "semimetrizable": true, "sigma-space": false}, "verdict": "impossible", "statement": "Monotonically normal semimetrizable spaces are stratifiable (Heath-Lutzer-Zenor), hence sigma-spaces (Heath; cited, not reconstructed).", "confidence": "medium"},
 {"literals": {"symmetrizable": true, "t2": true, "frechet-urysohn": true, "semimetrizable": false}, "verdict": "impossible", "statement": "Hausdorff symmetrizable Frechet-Urysohn spaces are semimetrizable.", "confidence": "high"},
 {"literals": {"embeds-in-w-group": true, "separable": true, "pseudometrizable": false}, "verdict": "impossible", "statement": "Separable subspaces of topological W-groups are pseudometrizable (countable W-spaces are first countable; closure of a first countable subgroup is first countable).", "confidence": "high"},
 {"literals": {"w-space": true, "countable": true, "first-countable": false}, "verdict": "impossible", "statement": "Countable W-spaces are first countable.", "confidence": "high"},
 {"literals": {"well-based": true, "gdelta-points": true, "first-countable": false}, "verdict": "impossible", "statement": "A well-based space with G-delta points is first countable.", "confidence": "high"},
 {"literals": {"monotonically-normal": true, "semimetrizable": true, "symmetrizable": true, "metrizable": false, "pseudometrizable": false, "developable": false, "moore-space": false, "sigma-locally-finite-base": false, "aleph-space": false, "sigma-locally-finite-k-network": false, "embeds-in-w-group": false, "locally-metrizable": false, "perfectly-normal": true, "sigma-space": true, "hereditarily-paracompact": true, "gdelta-space": true, "normal": true, "pseudonormal": true, "collectionwise-normal": true, "completely-normal": true, "fully-normal": true, "shrinking": true, "w-space": true, "first-countable": true, "frechet-urysohn": true, "sequential": true, "weakly-first-countable": true, "hereditarily-collectionwise-normal": true, "proximal": false}, "verdict": "space", "statement": "butterfly-space (monotonically normal and semimetrizable; no sigma-locally finite k-network; does not embed in a W-group)", "confidence": "high"},
 {"literals": {"monotonically-normal": true, "symmetrizable": false, "frechet-urysohn": true, "w-space": true, "weakly-first-countable": true, "sequential": true, "first-countable": true, "embeds-in-w-group": false, "semimetrizable": false}, "verdict": "space", "statement": "sorgenfrey-line (monotonically normal; not symmetrizable; does not embed in a W-group)", "confidence": "high"},
 {"literals": {"monotonically-normal": true, "symmetrizable": false, "first-countable": true, "weakly-first-countable": true}, "verdict": "space", "statement": "michael-line (monotonically normal, not symmetrizable)", "confidence": "high"},
 {"literals": {"proximal": true, "monotonically-normal": true, "w-space": true, "frechet-urysohn": true, "sequential": true, "gdelta-diagonal": true, "gdelta-points": true, "first-countable": false, "semimetrizable": false, "symmetrizable": false, "well-based": false, "locally-compact": false, "core-compact": false, "embeds-in-w-group": true, "completely-regular": true, "t2": true, "hereditarily-paracompact": true, "separable": false}, "verdict": "space", "statement": "Y = (omega x omega_1) with one point at infinity, the subspace (omega x omega_1) + {(omega,infinity)} of (omega+1) x A(omega_1)", "confidence": "high"},
 {"literals": {"semimetrizable": true, "developable": false, "sigma-locally-finite-k-network": false, "baire": false, "second-category": false, "strongly-choquet": false, "cardinality-c": true}, "verdict": "space", "statement": "butterfly space x rationals", "confidence": "high"},
 {"literals": {"semimetrizable": true, "developable": false, "sigma-locally-finite-k-network": false, "cardinality-c": false, "baire": true}, "verdict": "space", "statement": "butterfly space x discrete space of cardinality 2^c", "confidence": "high"},
 {"literals": {"monotonically-normal": true, "symmetrizable": true, "perfectly-normal": false}, "verdict": "open", "statement": "Not settled; also open for not-sigma-space, not-gdelta-space, not-hereditarily-paracompact.", "confidence": "low"},
 {"literals": {"hereditarily-collectionwise-normal": true, "symmetrizable": true, "hereditarily-paracompact": false}, "verdict": "open", "statement": "Would follow from 'symmetrizable implies subparacompact' (possibly Burke; unverified).", "confidence": "low"},
 {"literals": {"proximal": true, "semimetrizable": true, "locally-metrizable": false}, "verdict": "open", "statement": "Not settled; compact and separable cases are metrizable.", "confidence": "low"},
 {"literals": {"proximal": true, "embeds-in-w-group": false}, "verdict": "open", "statement": "Not settled.", "confidence": "low"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
