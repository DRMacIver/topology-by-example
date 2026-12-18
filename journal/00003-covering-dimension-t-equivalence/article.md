Are the pointwise function spaces $C_p([0,1])$ and $C_p([0,1]^2)$ homeomorphic?

More generally, two Tychonoff spaces $X$ and $Y$ are *$t$-equivalent* if $C_p(X)$ and $C_p(Y)$—their spaces of continuous real-valued functions equipped with the topology of pointwise convergence—are homeomorphic. In 1982, Pestov proved that *linear* homeomorphisms of $C_p$ ($l$-equivalence) preserve covering dimension $\dim X$, and in 1988 Gul'ko extended this to *uniform* homeomorphisms ($u$-equivalence). Whether an arbitrary *topological* homeomorphism between $C_p(X)$ and $C_p(Y)$ preserves $\dim X$ became one of the signature open problems of $C_p$-theory, posed by Arhangel'skii (and highlighted in *Open Problems in Topology*, 1990, and the *Encyclopedia of General Topology*). Even the concrete test case $C_p([0,1]) \not\cong C_p([0,1]^2)$ (TBE-OP-0007) remained notoriously resistant.

### The main result

In this paper we present a complete $\mathsf{ZFC}$ proof—contributed by Evgenii Pavlov—that **$t$-equivalence preserves covering dimension** for all Tychonoff spaces (TBE-OP-0015), where $\dim X \le n$ means that every finite cover of $X$ by cozero sets admits a finite cozero refinement of order at most $n + 1$ (agreeing with the usual open-cover dimension on normal spaces):

$$
C_p(X) \cong C_p(Y) \implies \dim X = \dim Y.
$$

In fact, the compact metrizable case holds even for a continuous map $H : C_p(X) \to C_p(Y)$ admitting a continuous right inverse $G : C_p(Y) \to C_p(X)$ (TBE-OP-0056), immediately giving $C_p([0,1]) \not\cong C_p([0,1]^2)$ (TBE-OP-0007), $C_p(2^\omega) \not\cong C_p([0,1])$ (TBE-OP-0026), and invariance under $at$-equivalence—the existence of a homeomorphism $\mathbb{R}^X \xrightarrow{\sim} \mathbb{R}^Y$ carrying $C_p(X)$ onto $C_p(Y)$ (TBE-OP-0641).

### The core idea: closed two-sided pivot matchings

Why does a mere homeomorphism $H : C_p(X) \to C_p(Y)$—with no linearity and no uniform continuity—still remember the finite-dimensional geometry of $X$ and $Y$?

1. **Finite control sets force a point-to-point hit.** Evaluating $H$ at $G(0)$ gives, for each $y \in Y$, a finite control set $S \subseteq X$ and tolerance $1/(k+1)$ controlling $H(f)(y)$. Conversely, evaluating $G$ (rescaled by $k$) at $0$ gives for each $x \in S$ a finite control set $T(x) \subseteq Y$. Complete regularity forces $y \in \bigcup_{x \in S} T(x)$: otherwise a bump function $v \in C(Y, \mathbb{R})$ vanishing on $\bigcup_{x \in S} T(x)$ with $v(y) = 1$ would perturb $G(v)$ by less than $1/(k+1)$ on $S$, contradicting $H(G(v))(y) = v(y) = 1$.
2. **Countably many closed bijective matchings.** Encoding the rational perturbation witnesses (pivots) in both directions produces a countable family of *closed* relations $R_j \subseteq Y \times X$ that are single-valued in *both* coordinates and whose projections cover $Y$.
3. **From compact metrizable to arbitrary Tychonoff spaces.** When $X$ and $Y$ are compact metrizable, compactness turns both projections of each $R_j$ into closed embeddings, covering $Y$ by countably many closed copies of closed subsets of $X$; the countable closed sum theorem transfers $\dim Y \le \dim X$ at once. For arbitrary Tychonoff spaces, given any finite cozero cover of $Y$, a countable closure constructs compact metrizable coordinate images $\mathrm{Image}(A)$ and $\mathrm{Image}(B)$ of $\beta X$ and $\beta Y$ such that $\dim(\mathrm{Image}(A)) \le \dim \beta X$, $\mathrm{Image}(B)$ detects the cover, and countably many closed bijective matchings $R_j \subseteq \mathrm{Image}(B) \times \mathrm{Image}(A)$ cover the image of $Y$. Applying the countable closed sum theorem to $\bigcup_j \pi_1(R_j)$ yields the required finite cozero refinement on $Y$.
