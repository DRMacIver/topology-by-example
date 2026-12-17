Unlike full compactness, countable compactness and pseudocompactness are not preserved by finite products: classical examples of Terasaka (1952) and Novák (1953) provide countably compact Tychonoff spaces whose squares are not even pseudocompact. By contrast, a landmark theorem of W. W. Comfort and K. A. Ross (1966) shows that every product of pseudocompact topological groups is pseudocompact. Since every topological group is homogeneous, this raised a natural question: is the Comfort–Ross phenomenon a consequence of the group structure, or does topological homogeneity alone already force pseudocompactness to be productive?

In his chapter of *Open Problems in Topology* (1990, pp. 323–324), W. W. Comfort crystallized this line of inquiry into three closely linked $\mathsf{ZFC}$ questions:

- **Question 1B.3 (TBE-OP-0897):** Does there exist in $\mathsf{ZFC}$ a pseudocompact homogeneous Tychonoff space $X$ whose square $X \times X$ is not pseudocompact?
- **Question 1B.4(b) (TBE-OP-0781):** Does there exist in $\mathsf{ZFC}$ a countably compact homogeneous Tychonoff space $X$ whose square $X \times X$ is not pseudocompact?
- **Question 1B.6 (TBE-OP-3985):** Is every countably compact Tychonoff space a continuous retract of some countably compact homogeneous Tychonoff space?

### The main results

In this paper we answer all three questions affirmatively in $\mathsf{ZFC}$. Our main theorem establishes Comfort's Question 1B.6: **every countably compact Tychonoff space $Y$ is a continuous retract of a countably compact homogeneous Tychonoff space $X$.**

Applying this retract theorem to Novák's countably compact Tychonoff space $Y$ (whose square $Y \times Y$ is not pseudocompact) immediately settles Questions 1B.4(b) and 1B.3 as well: if $r : X \to Y$ is a continuous retraction, then $r \times r : X \times X \to Y \times Y$ is a continuous surjection, and because pseudocompactness is preserved by continuous surjections, $X \times X$ cannot be pseudocompact. Since every countably compact space is pseudocompact, $X$ simultaneously witnesses both the countably compact and pseudocompact questions. In particular, by the Comfort–Ross theorem, $X$ admits no compatible topological group structure.

### How the construction works

Given a nonempty countably compact Tychonoff space $Y$, we realize the homogeneous envelope $X$ as the translation orbit
$$X \;=\; \bigl\{\rho_f(g) : g \in G\bigr\} \;\subseteq\; Y^G, \qquad \rho_f(g)(x) \;=\; f(gx),$$
of a single labelling $f : G \to Y$ on a suitably large free group $G$. Any such orbit in $Y^G$ is automatically Tychonoff and homogeneous, because left shifts $z \mapsto (x \mapsto z(kx))$ act as homeomorphisms permuting the rows transitively. The entire task is therefore to build $f : G \to Y$ so that:

1. **A continuous section of evaluation at the identity.** At stage $0$, we include a family of generators $s(y)$ ($y \in Y$) with $f(s(y)) = y$ and $f(s(y)x) = f(x)$ for every $x \neq 1$. Then $y \mapsto \rho_f(s(y))$ is a continuous section of the evaluation map $z \mapsto z(1)$, making $Y$ a continuous retract of $X$.
2. **Simultaneous ultrafilter limits via a two-value strip condition.** Throughout a transfinite recursion of length $\omega_1$, we maintain the algebraic invariant that for every nonidentity $\delta$ and every $g$ in the current free subgroup,
   $$f(g\delta) = f(\delta) \quad\text{or}\quad f(g) = f(\delta^{-1}).$$
   For any sequence $(v_n)$ of words and any two distinct columns $x \neq y$, this invariant forces $f(v_n x)$ and $f(v_n y)$ to avoid the finite two-element set $\{f(x^{-1}y), f(y^{-1}x)\}$ at most one at a time. Consequently, if some column takes infinitely many values along $(v_n)$, countable compactness of $Y$ yields a free ultrafilter along which that column converges while every other column is forced into a finite set and therefore converges as well.
3. **Extending the labelling to new generators.** At each countable ordinal stage $\alpha < \omega_1$, every sequence $(v_n)$ of earlier words is assigned a fresh generator $(\alpha, k)$ whose chosen limit row $h$ satisfies the strip condition by closedness of singletons in $Y$. Any new reduced word is labelled by reading its rightmost new letter and evaluating either $h$ (if that letter is positive) or the previous labelling $f$ (if negative) on the old suffix. A short cancellation analysis shows that this preserves the strip condition globally while leaving all higher-rank columns constant across earlier rows and new generator rows, so every sequence in $G$ acquires a cluster point in $X$ by stage $\omega_1$.
