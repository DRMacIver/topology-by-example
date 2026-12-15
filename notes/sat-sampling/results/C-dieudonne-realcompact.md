# Cluster C: Dieudonné completeness, realcompactness and relatives

Definitions are the repository's. Two points matter here. Dieudonné completeness (DC) does not require the
uniformity to be separated. Realcompact means closed in some $\mathbb R^J$, so it includes Tychonoff and $T_2$.

## 0. The underlying facts

**Theorem A.** Every $T_1$ fully $T_4$ space is Dieudonné complete. More generally $R_0$ is enough in
place of $T_1$. $T_1$ cannot be dropped: the Sierpiński space is $T_0$ and fully $T_4$ but not regular, so it is
not uniformizable.

*Proof.* For an open cover $\mathcal V$ put $D_{\mathcal V}=\bigcup\{V\times V:V\in\mathcal V\}$, so that
$D_{\mathcal V}[x]=\operatorname{St}(x,\mathcal V)$. Let $\Phi$ be the family of all sets $D_{\mathcal V}$.

- Each $D_{\mathcal V}$ contains the diagonal and is symmetric.
- $D_{\mathcal V\wedge\mathcal V'}\subseteq D_{\mathcal V}\cap D_{\mathcal V'}$.
- Let $\mathcal W$ be an open point-star refinement of $\mathcal V$. If $(x,y),(y,z)\in D_{\mathcal W}$, then
  $x,z\in\operatorname{St}(y,\mathcal W)\subseteq V$ for some $V\in\mathcal V$, so $D_{\mathcal W}\circ D_{\mathcal W}\subseteq D_{\mathcal V}$.

So $\Phi$ is a base of a uniformity $\mathcal N$.

The uniformity $\mathcal N$ induces the topology:

- Each $D_{\mathcal V}[x]=\operatorname{St}(x,\mathcal V)$ is an open neighbourhood of $x$, so uniformly open sets are open.
- Let $x\in U$ with $U$ open. The cover $\{U,X\setminus\{x\}\}$ is open by $T_1$; under $R_0$ use $X\setminus\overline{\{x\}}$ instead. Take a point-star refinement $\mathcal V$ of it. Then $\operatorname{St}(x,\mathcal V)$ lies in a member that contains $x$, which must be $U$. So $D_{\mathcal V}[x]\subseteq U$.

Completeness:

1. A Cauchy filter $\mathcal F$ converges to each of its cluster points. Let $p$ be a cluster point and $N$ a neighbourhood of $p$. Pick a symmetric $E\in\mathcal N$ with $E\circ E[p]\subseteq N$, and $A\in\mathcal F$ with $A\times A\subseteq E$. Then $A$ meets $E[p]$, say at $q$, so $A\subseteq E[q]\subseteq E\circ E[p]\subseteq N$.
2. Suppose a Cauchy $\mathcal F$ has no cluster point. Then each $x$ has an open $U_x\ni x$ and an $F_x\in\mathcal F$ with $U_x\cap F_x=\varnothing$.
3. Let $\mathcal V$ be a point-star refinement of $\{U_x\}$. Cauchyness gives $A\in\mathcal F$ with $A\times A\subseteq D_{\mathcal V}$. For any $a\in A$ we get $A\subseteq\operatorname{St}(a,\mathcal V)\subseteq U_x$ for some $x$.
4. Then $A\cap F_x=\varnothing$, which contradicts $A,F_x\in\mathcal F$. $\blacksquare$

**Corollary A′.** Paracompact $+$ $T_2$ $\Rightarrow$ DC. The chain uses recorded theorems: paracompact $T_2$
$\Rightarrow$ normal, then normal paracompact $\Rightarrow$ fully $T_4$, and $T_2\Rightarrow T_1$.

**Theorem B (new; Creede/Burke style).**

(i) Every semimetrizable space has σ-discrete closed refinements, and it is subparacompact in the repository's sense.

(ii) Every collectionwise normal semimetrizable space is paracompact $T_2$, and hence DC.

*Proof of (i).* Let $d$ be a symmetric distance as in the definition.

1. Put $G_n(U)=\overline{\{x:B_d(x,1/n)\subseteq U\}}$.
2. $G_n(U)\subseteq U$. Suppose $z\in\overline{\{x:B(x,1/n)\subseteq U\}}\setminus U$. The ball $B(z,1/n)$ is a neighbourhood of $z$, so it contains some $x$ with $B(x,1/n)\subseteq U$. By symmetry $z\in B(x,1/n)\subseteq U$, a contradiction.
3. $G_n(U)$ is monotone in $U$, and $\bigcup_nG_n(U)=U$ because the balls form neighbourhood bases.
4. Well-order an open cover $\{U_\alpha\}$ and put $F_{n,\alpha}=G_n(U_\alpha)\setminus\bigcup_{\beta<\alpha}U_\beta$. Each $F_{n,\alpha}$ is closed and lies in $U_\alpha$.
5. The sets cover $X$. Let $\alpha(x)$ be the least $\alpha$ with $x\in U_\alpha$. Then $x\in F_{n,\alpha(x)}$ for some $n$.
6. For fixed $n$ the family $(F_{n,\alpha})_\alpha$ is discrete. Let $W=\bigcup_{\beta<\alpha(x)}U_\beta$ and consider the neighbourhood $U_{\alpha(x)}\setminus G_n(W)$ of $x$; note $x\notin W\supseteq G_n(W)$.
   - It misses $F_{n,\gamma}$ for $\gamma>\alpha(x)$, since those sets avoid $U_{\alpha(x)}$.
   - It misses $F_{n,\gamma}$ for $\gamma<\alpha(x)$, since $F_{n,\gamma}\subseteq G_n(U_\gamma)\subseteq G_n(W)$ by monotonicity.
7. To get the repository's form, write $\mathcal F_n$ for the $n$-th discrete family and $H_n=\bigcup\mathcal F_n$; any union of members of a discrete family of closed sets is closed. Put
   $$\mathcal V_n=\{U(F)\setminus(H_n\setminus F):F\in\mathcal F_n\}\cup\{U\setminus H_n:U\in\mathcal U\}.$$
   This is an open cover refining $\mathcal U$. A point $x\in F\in\mathcal F_n$ lies in exactly one member of $\mathcal V_n$.

*Proof of (ii).*

1. Semimetrizable spaces are $T_1$, and CWN implies normal, so the space is regular and $T_2$.
2. For each $n$, CWN expands $\mathcal F_n$ to pairwise disjoint open sets $O_F\supseteq F$.
3. Normality gives an open $W$ with $H_n\subseteq W\subseteq\overline W\subseteq\bigcup O_F$. Then $\{O_F\cap W\}$ is discrete.
4. The sets $(O_F\cap W)\cap U(F)$, taken over all $n$ and $F$, form a σ-discrete open refinement of $\mathcal U$.
5. Michael's theorem (regular spaces with σ-locally finite open refinements are paracompact) finishes the proof. $\blacksquare$

**Lemma C.** A countably compact DC space is compact. So is a pseudocompact one, but we only need countable compactness.

*Proof.* Let the uniformity be complete.

1. If it were not totally bounded, some entourage $D$ would admit points $x_n$ with $x_n\notin D[x_m]$ for $m<n$.
2. Take a symmetric $E$ with $E\circ E\subseteq D$. A cluster point $p$ of $(x_n)$ gives $m<n$ with $x_m,x_n\in E[p]$, so $x_n\in D[x_m]$, a contradiction.
3. So the uniformity is complete and totally bounded. Every ultrafilter is then Cauchy and converges, so the space is compact. $\blacksquare$

## 1. metrizable + not-dieudonne-complete: IMPOSSIBLE

Metrizable spaces are paracompact (recorded) and $T_2$, so they are DC by Corollary A′. The sub-combination
already impossible is paracompact + $T_2$ + not-DC. Note that the metric uniformity itself need not be complete;
the completeness comes from the fine uniformity.

## 2. monotonically-normal + not-dieudonne-complete: SPACE `omega-one` ($\omega_1$)

**Monotonically normal.** $\omega_1$ is $T_1$. Define $\mu(x,U)=\{x\}$ for $x=0$ or $x$ a successor. For $x$ a limit,
let $\mu(x,U)=(f,x]$ with $f<x$ least such that $(f,x]\subseteq U$. These sets are open.

Suppose $z\in\mu(x,U)\cap\mu(y,V)$ with $x<y$. Then $z\le x<y$, so $\mu(y,V)\neq\{y\}$. Hence
$\mu(y,V)=(f',y]$ with $f'<z\le x$, so $x\in V$.

The repository does not yet have the general fact that GO-spaces are monotonically normal.

**Not DC.** $\omega_1$ is countably compact (every countable set is bounded) and not compact, so Lemma C applies.

This one space also settles section 7(b) below.

## 3. metrizable / completely-metrizable + not-realcompact: INDEPENDENT (large-cardinal strength)

Call a cardinal *measurable* (Ulam) if a set of that size carries a countably complete nonprincipal ultrafilter.
The least such cardinal is measurable in the strong sense, and in particular strongly inaccessible.

**ZFC proves:**

> there is a metrizable non-realcompact space ⇔ there is a completely metrizable non-realcompact space
> ⇔ there is a discrete non-realcompact space ⇔ a measurable cardinal exists.

**(⇐)** Let $p$ be a countably complete nonprincipal ultrafilter on a discrete $D$. Discrete spaces are completely
metrizable (use the 0–1 metric).

1. For each $f:D\to\mathbb R$, countable completeness gives a unique $r_f$ with $f^{-1}(r_f)\in p$. Not all the sets $f^{-1}[n,\infty)$ lie in $p$, and the same holds below. Now intersect countably many members of $p$.
2. The point $\varphi=(r_f)_f\in\mathbb R^{C(D)}$ lies in the closure of $e(D)$. A basic neighbourhood fixes $f_1,\dots,f_k$, and any $d\in\bigcap f_i^{-1}(r_{f_i})\in p$ works.
3. $\varphi\notin e(D)$. For $d\in D$, the indicator $\chi_{\{d\}}$ has $r=0$ but $e(d)(\chi_{\{d\}})=1$.
4. So the evaluation map is not a closed embedding, and $D$ is not realcompact by the recorded criterion.

**(⇒)** Suppose there is no measurable cardinal and $X$ is metrizable. Let $\mathcal Z$ be a z-ultrafilter with
the countable intersection property. Such a filter is closed under countable intersections. By Hewitt's
characterisation (Gillman–Jerison 8.4), it suffices to show that $\mathcal Z$ is fixed.

1. Fix $n$. By Stone's theorem the cover by $1/n$-balls has an open refinement $\bigcup_k\mathcal V_{n,k}$ with each $\mathcal V_{n,k}$ discrete.
2. Put $O_k=\bigcup\mathcal V_{n,k}$. In a metric space every closed set is a zero set. If $X\setminus O_k\in\mathcal Z$ for all $k$, then their intersection would be nonempty, but it is empty. So some $Z\in\mathcal Z$ lies in some $O_k$.
3. For $\mathcal S\subseteq\mathcal V_{n,k}$, the set $Z\cap\bigcup\mathcal S$ is clopen in $Z$, hence a zero set. Primeness makes $\{\mathcal S: Z\cap\bigcup\mathcal S\in\mathcal Z\}$ a countably complete ultrafilter on $\mathcal V_{n,k}$.
4. With no measurable cardinal this ultrafilter is principal. So $\mathcal Z$ contains a set $Z_n$ of diameter at most $2/n$.
5. Then $\bigcap_nZ_n=\{x\}$ lies in $\mathcal Z$.

The same holds with Shirota's theorem in place of this argument (Gillman–Jerison 15.20).

**Consistency.** "No measurable cardinal" is consistent relative to ZFC (V = L). The existence of a measurable
cardinal is not provably consistent relative to ZFC. So the combination is consistent only relative to a
measurable cardinal, and ZFC alone can refute neither it nor its negation (assuming the large cardinal is
consistent).

**Data note.** Measurable cardinals are $>2^{\mathfrak c}$. So every metrizable space of size at most $2^{\mathfrak c}$ is
realcompact, already by the recorded submetrizable/$2^{\mathfrak c}$ theorem. That should settle
`discrete-supercontinuum` and `l1-supercontinuum` if their size is at most $2^{\mathfrak c}$.

## 4. hereditarily-realcompact + …

**(a) + not-strongly-kc: IMPOSSIBLE.** Hereditarily realcompact spaces are strongly KC; no further hypothesis is needed.

1. A countably compact subspace $A$ is realcompact and pseudocompact, so it is compact. This is the recorded *general* theorem `hereditarily-realcompact-countably-compact-subspaces`. It is not phrased as an implication, which is why the solver misses it.
2. Compact subsets of the $T_2$ space $X$ are closed. Realcompact implies $T_2$.

**(b) + not-para-lindelof, (c) + not-meta-lindelof, and 8 (not-meta-lindelof + submetacompact): SPACE
`niemytzki-plane` $L$.**

*Hereditarily realcompact.*

1. The identity map from $L$ to the closed Euclidean half-plane is a continuous injection, so every subspace $S$ is submetrizable.
2. Each such $S$ is also completely regular (recorded for $L$, and the property is hereditary) and has $|S|\le\mathfrak c$.
3. The recorded theorem `submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact` therefore applies to every $S$.

*Not meta-Lindelöf.* Cover $L$ by the open upper half-plane together with the sets
$D_p=\{(p,0)\}\cup(\text{open disc of radius }1\text{ tangent at }p)$.

1. Let $\mathcal V$ be a point-countable open refinement. Choose $V_p\ni(p,0)$ in $\mathcal V$. Then $V_p\subseteq D_p$, so the $V_p$ are pairwise distinct.
2. $V_p$ contains the tangent disc of some radius $r_p$. For some $n$, the set $S=\{p:r_p\ge1/n\}$ is uncountable.
3. Let $x$ be a condensation point of $S$ and $0<y<1/n$. The point $(x,y)$ lies in the disc of radius $1/n$ tangent at $p$ whenever $|x-p|<\sqrt{y/n}$. Indeed, $(x-p)^2<2y/n-y^2$ follows from $(x-p)^2<y/n$ and $y<1/n$.
4. So $(x,y)$ lies in uncountably many $V_p$, a contradiction.

Hence $L$ is also not para-Lindelöf, since locally countable refinements are point-countable.

*Submetacompact.* $L$ is developable and $T_1$, hence semimetrizable (recorded). By Theorem B(i) it is
subparacompact, hence submetacompact (recorded).

The repository has no implication "developable ⇒ subparacompact"; Theorem B(i) supplies it.

## 5. not-collectionwise-normal + shrinking: SPACE `bing-example-g`

**Lemma D.** A normal space whose set $N$ of non-isolated points is closed and discrete is shrinking.

*Proof.* Every subset of $N$ is closed in $X$. Let $\mathcal U$ be an open cover.

1. Choose $U(x)\ni x$ in $\mathcal U$ for each $x$. Put $N_U=\{x\in N:U(x)=U\}$, which is closed and disjoint from $X\setminus U$.
2. Normality gives an open $V_U$ with $N_U\subseteq V_U\subseteq\overline{V_U}\subseteq U$.
3. Let $R=X\setminus\bigcup_UV_U$. It consists of isolated points and is closed. Every subset $T\subseteq R$ is closed, because $T$ has no limit points: limit points would lie in $N\subseteq\bigcup V_U$, an open set disjoint from $T$.
4. Put $W_U=V_U\cup\{r\in R:U(r)=U\}$. Then $\overline{W_U}=\overline{V_U}\cup\{r\in R:U(r)=U\}\subseteq U$, and the $W_U$ cover $X$. $\blacksquare$

**Applying it to Bing's G.**

- It is normal and not CWN (recorded).
- Its non-isolated points are exactly the principal points $M$. $M$ is closed, and it is discrete: $C(x_r,\{\{r\}\})$ meets $M$ only in $x_r$.
- So Bing's G is shrinking.
- The same applies to `michael-bing-subspace`, which is normal and not CWN, with non-isolated points inside $M$. It is likely to apply to `bing-example-h` too, depending on its definition, which I did not check.

## 6. Dieudonné-completeness triples

**(a) not-DC + strongly-paracompact + {t2, urysohn, functionally-hausdorff, regular-hausdorff, submetrizable,
totally-separated}: all IMPOSSIBLE.**

- Each third property implies $T_2$, and strongly paracompact implies paracompact (recorded).
- Corollary A′ then applies. The minimal impossible combination is paracompact + $T_2$ + not-DC.

**(b) not-DC + regular-hausdorff + sigma-locally-finite-base: IMPOSSIBLE.** Regular plus a σ-locally finite base
implies paracompact (recorded); then Corollary A′.

**(c) not-DC + semimetrizable + fully-t4: IMPOSSIBLE** by Theorem A, since semimetrizable implies $T_1$.

**not-DC + semimetrizable + {collectionwise-normal, hereditarily-collectionwise-normal,
strongly-collectionwise-normal}: IMPOSSIBLE** by Theorem B(ii).

- Hereditarily CWN implies CWN.
- Strongly CWN implies CWN (recorded).

**(d) not-DC + semimetrizable + {normal, pseudonormal, completely-normal, shrinking, weakly-infinite-dimensional}:
OPEN.**

*Reductions.*

- Shrinking, completely normal and WID each imply normal. WID implies normal by taking the constant sequence of pairs.
- Normal and $T_1$ imply pseudonormal. So the weakest target is pseudonormal + semimetrizable + not-DC.

*What an example needs.*

- By Theorem B it must be subparacompact and not CWN.
- In the normal case it must also be perfectly normal: semi-stratifiable spaces are perfect.

*What I proved toward DC.* Let $X$ be normal and have σ-discrete closed refinements, and let $\mathcal F$ be a
fine-Cauchy filter with no cluster point. If $\mathcal F$ meets every member of a layer $H_n$, then Tietze applied
to functions constant on the pieces yields a countably complete nonprincipal ultrafilter on the index set of
$\mathcal F_n$. So, absent measurable cardinals, $\mathcal F$ avoids each $H_n$ separately. I could not get past
the step from "avoids each $H_n$" to a contradiction, because a Cauchy filter need not be countably complete.

*Candidate examples that fail.*

- Mrówka $\Psi(\mathcal A)$ for a MAD family $\mathcal A$ is never pseudonormal. For a countable subfamily $a_n$, take $a_n'=a_n\setminus\bigcup_{k<n}a_k$ and choose one point of $a_n'\cap Y$ for each $n$. This gives an infinite set almost disjoint from all of $\mathcal A$.
- The known consistent normal non-metrizable Moore spaces based on Q-sets are submetrizable of size at most $\mathfrak c$, hence realcompact and DC.

I do not know whether "is every normal Moore (or semimetrizable) space Dieudonné complete?" is settled in the
literature.

**(e) not-DC + locally-metrizable + {collectionwise-normal, shrinking, hereditarily-collectionwise-normal}:
SPACE `omega-one`.**

*Locally metrizable.* $[0,\alpha]$ is an open, countable, compact $T_2$ neighbourhood of $\alpha$, hence metrizable.

*HCWN and CWN.* They follow from monotone normality (section 2) by the recorded theorem.

*Shrinking.* Let $\mathcal U$ be an open cover.

1. For each limit $\alpha$ choose $U_\alpha\ni\alpha$ and $g(\alpha)<\alpha$ with $(g(\alpha),\alpha]\subseteq U_\alpha$. Fodor gives a stationary $S$ on which $g\equiv c$.
2. The piece $[0,c]$ is compact and clopen. Shrink a finite subcover of it inside $[0,c]$.
3. If some $U$ has $S_U=\{\alpha\in S:U_\alpha=U\}$ unbounded, then the closed set $(c,\omega_1)$ lies in $U$. Assign it to $U$.
4. Otherwise choose $\alpha_\xi\in S$ increasing with $\alpha_\xi>\sup S_{U_{\alpha_\eta}}$ for $\eta<\xi$. The $U_{\alpha_\xi}$ are then distinct. Assign the clopen set $(c,\alpha_\xi]$ to $U_{\alpha_\xi}$.
5. Each $W_U$ is a finite union of sets whose closures lie in $U$.

*Not DC* by Lemma C.

**not-DC + locally-metrizable + fully-t4: IMPOSSIBLE** by Theorem A. Locally metrizable implies $T_1$: if
$y\in\overline{\{x\}}$, then $x$ lies in a metrizable neighbourhood of $y$, which separates them.

**(f) not-DC + weakly-infinite-dimensional + {gdelta-diagonal, submetrizable}: OPEN.**

- Both versions reduce to normal + $G_\delta$-diagonal (or submetrizable) + not-DC.
- For submetrizable, ZFC proves impossibility for spaces of non-measurable cardinality. A completely regular space with a continuous injection into a metric space $M$ of non-measurable size is realcompact. $M$ is realcompact by §3, and its points are zero sets, so the image of a real z-ultrafilter is fixed at some $m$ and $f^{-1}(m)\in\mathcal Z$. So an example needs a measurable cardinal; I could not build one.
- The $G_\delta$-diagonal version has no partial result beyond the fact that a pseudocompact example is impossible (Chaber).

## 7. Realcompactness triples

**(a) pseudometrizable + not-realcompact + {not-locally-connected, not-locally-path-connected}, and
proximal + not-realcompact + {not-baire, not-second-category}: SPACE $\mathbb Q\times$ `indiscrete-pair`.**

- *Pseudometrizable:* $d((q,i),(q',j))=|q-q'|$.
- *Proximal:* every pseudometrizable space is. The entourage player plays $D_n=\{d<2^{-n}\}$. If $y\in\bigcap D_n[x_n]$, then $d(x_n,y)\to0$, so the sequence converges to $y$.
- *Not $T_0$*, hence not realcompact.
- The open sets are the sets $U\times\{0,1\}$, so the space behaves like $\mathbb Q$ for these properties:
  - not locally connected and not locally path-connected (the component $\{q\}\times2$ is not open);
  - meagre in itself, since each $\{q\}\times2$ is closed with empty interior. Hence it is not Baire and not second category.

**(b) not-locally-orderable + moore-space + {not-realcompact, not-hereditarily-realcompact}: SPACE
`mad-psi-space` $\oplus$ `plane`.**

*Ψ is Moore.* It is zero-dimensional $T_2$; the sets $\{a\}\cup(a\setminus F)$ are clopen by almost-disjointness. A
development is $\mathcal G_n=\{\{k\}:k\in\omega\}\cup\{\{a\}\cup(a\setminus n):a\in\mathcal A\}$.

*The sum.* Sums of Moore spaces are Moore. The sum is not realcompact, because Ψ is a closed, non-realcompact
subspace (recorded). It is therefore not hereditarily realcompact either.

*Not locally orderable* at points of the plane. Suppose a neighbourhood $N$ were a LOTS. A closed disc $D\subseteq N$
is connected, hence order-convex. Its subspace topology is then its order topology, so $D$ would be a compact
connected LOTS. Removing a non-end point disconnects such a LOTS, but no point disconnects a disc.

Ψ alone is locally orderable: points of $\mathcal A$ have neighbourhoods $\cong\omega+1$.

**(c) basically-disconnected + hereditarily-realcompact + {not-totally-disconnected, not-zero-dimensional,
not-punctiform}: all IMPOSSIBLE.**

- Basically disconnected + completely regular implies zero-dimensional. Given $x\in U$, take $f$ with $f(x)=1$ and $f=0$ off $U$. The cozero set $C=\{f>1/2\}$ has clopen closure with $x\in\overline C\subseteq\{f\ge1/2\}\subseteq U$.
- Zero-dimensional + $T_0$ (hence $T_1$) implies totally disconnected, which implies punctiform.
- Realcompact (not even hereditarily) supplies complete regularity and $T_2$.
- Minimal impossible combinations: {basically-disconnected, completely-regular, not-zero-dimensional} and {basically-disconnected, completely-regular, t0, not-totally-disconnected or not-punctiform}.

## Summary json

```json
[
 {"literals": {"fully-t4": true, "t1": true, "dieudonne-complete": false}, "verdict": "impossible", "statement": "Every T1 (indeed R0) fully T4 space is Dieudonné complete (the open-cover uniformity is compatible and complete).", "confidence": "high"},
 {"literals": {"paracompact": true, "t2": true, "dieudonne-complete": false}, "verdict": "impossible", "statement": "Paracompact Hausdorff spaces are Dieudonné complete (via normal paracompact => fully T4, then Theorem A); covers metrizable, strongly paracompact + T2-type, regular + sigma-locally-finite base.", "confidence": "high"},
 {"literals": {"semimetrizable": true, "subparacompact": false}, "verdict": "impossible", "statement": "Semimetrizable spaces are semi-stratifiable, hence every open cover has a sigma-discrete closed refinement, hence subparacompact.", "confidence": "high"},
 {"literals": {"semimetrizable": true, "collectionwise-normal": true, "paracompact": false}, "verdict": "impossible", "statement": "Collectionwise normal semimetrizable spaces are paracompact Hausdorff (sigma-discrete closed refinement expanded by CWN, then Michael), hence Dieudonné complete.", "confidence": "high"},
 {"literals": {"monotonically-normal": true, "locally-metrizable": true, "collectionwise-normal": true, "hereditarily-collectionwise-normal": true, "shrinking": true, "countably-compact": true, "compact": false, "paracompact": false, "dieudonne-complete": false}, "verdict": "space", "statement": "omega-one: monotonically normal, locally metrizable, shrinking (Fodor), not Dieudonné complete (countably compact DC spaces are compact).", "confidence": "high"},
 {"literals": {"metrizable": true, "realcompact": false}, "verdict": "independent", "statement": "ZFC proves: a metrizable (equivalently completely metrizable, equivalently discrete) non-realcompact space exists iff a measurable cardinal exists.", "confidence": "high"},
 {"literals": {"completely-metrizable": true, "realcompact": false}, "verdict": "independent", "statement": "Same as metrizable: equivalent in ZFC to the existence of a measurable cardinal (discrete space of measurable size).", "confidence": "high"},
 {"literals": {"hereditarily-realcompact": true, "strongly-kc": false}, "verdict": "impossible", "statement": "Hereditarily realcompact spaces are strongly KC: countably compact subspaces are compact, and the space is Hausdorff.", "confidence": "high"},
 {"literals": {"hereditarily-realcompact": true, "realcompact": true, "meta-lindelof": false, "para-lindelof": false, "submetacompact": true, "subparacompact": true, "semimetrizable": true, "moore-space": true}, "verdict": "space", "statement": "Niemytzki plane: hereditarily realcompact (subspaces submetrizable, completely regular, size <= c), not meta-Lindelöf (tangent-disc cover), subparacompact.", "confidence": "high"},
 {"literals": {"normal": true, "collectionwise-normal": false, "shrinking": true}, "verdict": "space", "statement": "Bing's Example G is shrinking: a normal space whose non-isolated points form a closed discrete set is shrinking.", "confidence": "high"},
 {"literals": {"semimetrizable": true, "pseudonormal": true, "dieudonne-complete": false}, "verdict": "open", "statement": "Unknown whether a pseudonormal (or normal, completely normal, shrinking, WID) semimetrizable space can fail Dieudonné completeness; such an example must be subparacompact and non-CWN.", "confidence": "medium"},
 {"literals": {"semimetrizable": true, "normal": true, "dieudonne-complete": false}, "verdict": "open", "statement": "Is every normal semimetrizable (normal Moore) space Dieudonné complete? Not settled here.", "confidence": "medium"},
 {"literals": {"submetrizable": true, "normal": true, "dieudonne-complete": false}, "verdict": "open", "statement": "Impossible for spaces of non-measurable cardinality (completely regular submetrizable such spaces are realcompact); with a measurable cardinal unresolved.", "confidence": "medium"},
 {"literals": {"gdelta-diagonal": true, "normal": true, "dieudonne-complete": false}, "verdict": "open", "statement": "Normal spaces with a G-delta diagonal failing Dieudonné completeness: not settled.", "confidence": "low"},
 {"literals": {"pseudometrizable": true, "proximal": true, "t0": false, "realcompact": false, "locally-connected": false, "locally-path-connected": false, "baire": false, "second-category": false}, "verdict": "space", "statement": "Rationals x indiscrete pair: pseudometrizable (so proximal), not T0 (so not realcompact), meagre in itself, not locally connected.", "confidence": "high"},
 {"literals": {"moore-space": true, "locally-orderable": false, "realcompact": false, "hereditarily-realcompact": false}, "verdict": "space", "statement": "Disjoint sum of a MAD Psi-space and the plane: Moore, not realcompact (closed Psi), not locally orderable (discs).", "confidence": "high"},
 {"literals": {"basically-disconnected": true, "completely-regular": true, "zero-dimensional": false}, "verdict": "impossible", "statement": "Completely regular basically disconnected spaces are zero-dimensional.", "confidence": "high"},
 {"literals": {"basically-disconnected": true, "completely-regular": true, "t0": true, "totally-disconnected": false}, "verdict": "impossible", "statement": "Completely regular T0 basically disconnected spaces are zero-dimensional T1, hence totally disconnected (and punctiform).", "confidence": "high"},
 {"literals": {"basically-disconnected": true, "completely-regular": true, "t0": true, "punctiform": false}, "verdict": "impossible", "statement": "Completely regular T0 basically disconnected spaces are punctiform.", "confidence": "high"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
