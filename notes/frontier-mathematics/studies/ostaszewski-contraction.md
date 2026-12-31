# Contracting the one-point compactification of a product

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Construction under ♦ and an unverified converse.** This is an informal note.

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Contractible](../../../content/properties/contractible.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md)

**Excluded**  [Fréchet–Urysohn](../../../content/properties/frechet-urysohn.md)

## Review of the argument

Multiply an Ostaszewski space by a ray, compactify by one point and translate up the ray. The continuity check uses compact boxes. A sequence of bounded height requires a different argument from one escaping to infinity. The proposed obstruction under PFA depends on the precise hypotheses of a recalled theorem and on the deductions following it. The two directions should be assessed separately.

## Working argument

My conclusion is that the answer should be independent of ZFC. The positive direction uses Ostaszewski's space. In the negative direction I rely on a recalled set-theoretic topology theorem whose exact generality I cannot verify here. I make that dependency explicit below.

##### A consistent positive answer

Suppose that there exists a locally compact, perfectly normal Hausdorff, countably compact, noncompact space $S$. Such a space exists under Jensen's diamond by Ostaszewski's theorem. Let

$$
Y=S\times[0,\infty),\qquad X=Y\cup\{\infty\}
$$

be the one-point compactification.

First, $Y$ is perfectly normal. For clarity, the product of a normal countably compact space with a compact metric space is normal by the countable paracompactness product theorem. Thus $S\times[0,1]$ is normal. Every open subset of this product is a countable union of rectangles $U_B\times B$, taking a countable base of intervals $B$ in the second factor and for $U_B$ the union of all opens $U$ with $U\times B$ in the given open set. Each rectangle is $F_\sigma$, so the product is perfectly normal and hence hereditarily normal. This covers $Y$ by identifying the ray with $[0,1)$.

The compact Hausdorff space $X$ is hereditarily normal too. For separated sets $P,Q$ both in $Y$, use hereditary normality of the open subspace $Y$. If $\infty\in P$, take open $W$ about $\infty$ whose closure misses $\overline Q$. Separate $P\cap Y,Q$ by disjoint opens of $Y$, add $W$ to the former and remove $\overline W$ from the latter.

Every point in $S$ is a $G_\delta$ and hence has a countable local base by regularity and countable compactness (use decreasing closed neighborhoods intersecting in the point). Thus $S$ is sequentially compact. For a sequence in $X$, pass to an infinite constant subsequence at infinity if possible, and otherwise discard the finitely many terms there. If the heights are unbounded, a subsequence of heights tending to infinity gives convergence to $\infty$. Bounded heights allow successive subsequence extraction in the two factors.

For $0\le u<1$, send $(s,r)$ to $(s,r+u/(1-u))$ and fix $\infty$. At $u=1$ send everything to infinity. This is continuous also near infinity since a compact subset of $Y$ lies in $K\times[0,M]$ for some compact $K\subset S$, and points outside this box stay outside at all times. Near time one all images miss the box. This contracts $X$.

Finally $S\times\{0\}$ has infinity in its closure by noncompactness, but every sequence there has a subsequence converging in that slice. Hausdorffness precludes convergence of the original sequence to infinity.

##### An obstruction in ZFC

No contractible hereditarily normal Hausdorff space $X$ contains a copy of $\omega_1$ with its order topology. Identify a proposed copy with the ordinals below $\omega_1$, and write $H_t$ for a contraction from identity to constant.

For each rational time in $[0,1]$, the fixed points on the copy form a closed subset of $\omega_1$, hence either a club (closed unbounded set) or bounded. Intersect the clubs and cut off the bounded sets to get a club $C$ on which each rational time fixes everyone or no one. The closure in time of the rationals fixing everyone on $C$ contains zero and omits one, by continuity and constancy at one. At its maximum $s$ everyone on $C$ is fixed. Choose rational $t_n>s$ tending to $s$, and put $g_n(\alpha)=H_{t_n}(\alpha)$. These maps have no fixed points on $C$.

We can thin $C$ to a club $D$ so that

$$
g_n(D)\cap D=\varnothing,\qquad
D\cap\bigcap_{\gamma<\omega_1}\overline{g_n([\gamma,\omega_1))}=\varnothing
\quad(n\in\mathbb N).
$$

Indeed, the intersection of tail closures for each map has at most one point, since continuous real functions on $\omega_1$ are eventually constant and continuous real functions separate points of $X$. Discard these countably many possible points of the copy by taking a tail. For a given map, if the inverse image of some $[0,\beta]$ is unbounded, it is a club, and on a tail of that club the map is constant (the target segment is compact metrizable). Restrict to that club and discard the constant value. Otherwise all such inverse images are bounded. Also the intersection of $g_n([0,\beta])$ with the copy is bounded. In fact, if unbounded, this intersection is a club by compactness of the image, whereas the compact image of a countable segment is countable. Pass to the club of limit ordinals $\delta$ for which all these bounds for $\beta<\delta$ are below $\delta$. Such closure points form a club by countable iteration of taking larger bounds. Two different ordinals of this club cannot map one to the other, in either order. Equality is already excluded. Countable intersections of clubs finish the thinning.

Let $L$ be the nonisolated points of $D$, and $B=D\setminus L$. Set $A=\bigcup_n g_n(L)$. Then $A$ misses $\overline B$ provided we control possible limit points of the copy outside it. In fact the closure of the copy outside itself has at most one point $p$, by compactness of bounded segments and the same real-function tail argument. **If it exists, omit $p$ from the ambient space when separating the sets**, replacing $A$ by $A\setminus\{p\}$. In that event, for each $\lambda\in L$, the sequence $g_n(\lambda)\to\lambda$ still belongs to the reduced set eventually.

Also $B$ misses $\overline A$. Fix $b\in B$. For each individual $n$, a neighborhood of $b$ misses the image of a tail by the thinning, and the image of a bounded closed initial part of $L$ is compact and misses $b$. For uniformity as $n\to\infty$, choose continuous $f:X\to[0,1]$ equal to one at $b$ and zero on the closure of a tail of the copy. The map

$$
\alpha\mapsto(t\mapsto f(H_t(\alpha)))
$$

is continuous into the metric space of continuous functions with the uniform norm by compactness of the time interval. Thus it is constant on a tail, and its common value at time $s$ is zero since $C$ is unbounded. All sufficiently large $n$ therefore send this tail into $\{f<1/2\}$. On the remaining bounded closed portion of $L$, take the image under $H$ of its product with $\{s\}\cup\{t_n:n\in\mathbb N\}$. This is compact and misses $b$, as required.

By hereditary normality separate the reduced $A$ and $B$ by disjoint open sets $U,V$ in the reduced ambient space. These are open in $X$. For every $\lambda\in L$, eventually $g_n(\lambda)\in U$. Hence the relative open sets $D\cap g_n^{-1}(U)$ cover $L$. For each fixed $n$ this open set may also meet $B$, but for each $b\in B$ eventually $g_n(b)\in V$. Consequently

$$
B=\bigcup_m\bigcap_{n\ge m}\{\alpha\in D:g_n(\alpha)\notin U\}.
$$

Each closed set on the right misses the club $L$, so is bounded. This contradicts unboundedness of $B$.

##### The negative direction under additional hypotheses

Here is the precise set-theoretic input I need, besides $\mathfrak b=\mathfrak c$ (the bounding number equals the continuum).

* Every regular Hausdorff sequentially compact noncompact space contains a copy of $\omega_1$.

I recall a result of Dow under the Proper Forcing Axiom in this form, but am uncertain of the exact hypotheses. The following deduction is conditional on that statement. PFA implies $\mathfrak b=\mathfrak c$.

Under the displayed input, any candidate $X$ must be sequential. Indeed every sequentially closed subset is sequentially compact, hence compact by the obstruction above, hence closed.

I give the remaining argument since sequentiality alone would not suffice. Suppose $x\in\overline E$ is not a sequence limit from $E$. Let $E'$ be the set of all limits of sequences in $E$, including constants. Since $E'$ is not closed, there are distinct $y_n\in E'$ converging to some $z\notin E'$. After discarding finitely many terms all $y_n$ lie outside $E$. Take pairwise disjoint open neighborhoods $O_n$ of $y_n$ missing $z$, by recursively separating each from the rest of the convergent sequence and avoiding earlier closures. In each choose a sequence of distinct points $a_{nk}\in E\cap O_n$ tending to $y_n$. Write $T=\{a_{nk}\}$ and $F=X\setminus\bigcup_n O_n$.

Recursively for $\xi<\mathfrak c$ choose points $p_\xi\in F\setminus\{z\}$ in the closure of $T$ and open neighborhoods $W_\xi$ whose closures miss $\{z\}\cup\{y_n:n\in\mathbb N\}$. Require each neighborhood to exclude all earlier and later chosen points. At stage $\xi$, the earlier points are separated from $\{y_n\}$ as sets, since their closure lies in $F$ and they omit $z$. Take disjoint opens $P,Q$ about the earlier points and the $y_n$, respectively. For each earlier $\eta$, sufficiently far along each row $n$ all entries avoid $W_\eta$. By $\xi<\mathfrak b$ choose a function eventually dominating all these row thresholds. Choose one entry per row beyond that bound and inside $Q$. A convergent subsequence has limit $p_\xi\in F$, since it visits each $O_n$ at most once. It cannot tend to $z$, and its limit avoids $P$ and every earlier $W_\eta$. Moreover the limit is outside the closure of the earlier points **if** those points lie in an open set disjoint from a neighborhood of the limit. To ensure this last detail, use the following refinement of the construction.

At each stage take two disjoint opens about the earlier points and the $y_n$ as above. Work in $X\setminus\{z\}$, where the closure of the earlier points and the set of $y_n$ are disjoint closed sets. By normality there, take $Q$ with relative closure disjoint from the relative closure of earlier points. This is open in $X$, and the limit is not $z$, so it indeed avoids the closure of earlier points. Now regularity gives $W_\xi$ avoiding all earlier points and with closure missing the indicated compact sequence.

Thus $D_*=\{p_\xi:\xi<\mathfrak c\}$ is closed discrete in the separable normal subspace $T\cup D_*$, since $T$ misses $F$. This contradicts Jones's lemma, or directly, Urysohn functions separating each subset of $D_*$ from its complement in $D_*$ give $2^{\mathfrak c}$ continuous functions, while restrictions to the countable dense set permit at most $\mathfrak c$.

This proves nonexistence under the two stated additional hypotheses. The outstanding verification for a full independence conclusion is the consistency of the indicated sequential compactness theorem together with $\mathfrak b=\mathfrak c$, in particular the precise scope of the PFA result recalled above.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
