---
name: Upper-right rectangles in closures
status: lean
lean: TopologyByExample.NyikosDowker.ladder_and_uncountable_closures
references:
- {source: nyikos-1999-dowker, locator: "Section 1.3, pp. 269–270"}
---
## Statement

For every nonzero countable limit ordinal $\lambda$ and every $k \in \mathbb{N}$,
$$
R(\lambda, k) \subseteq \overline{L_\lambda(\mathbb{N}) \times \{k\}}.
$$
Consequently, the closure of any uncountable subset of $X$ contains an
upper-right rectangle $R(\lambda, k)$.

## Proof

Fix a nonzero countable limit ordinal $\lambda$ and $k \in \mathbb{N}$, and
write $S = L_\lambda(\mathbb{N}) \times \{k\}$. We show by transfinite induction
on countable limit ordinals $\mu \ge \lambda$ that every point $(\mu + p, q)$
with $p \in \mathbb{N}$ and $q \ge k$ belongs to $\overline{S}$.

*Base step ($\mu = \lambda$).* Let $p \in \mathbb{N}$ and $q \ge k$. For every
$r \in \mathbb{N}$, the basic neighbourhood $V_r(\lambda + p, q)$ contains the
centre $(\xi_\lambda(p, q, r), k)$, because $k \le q$ and
$(\xi_\lambda(p, q, r), k) \in K_{p,q,r,k} \subseteq V_r(\lambda + p, q)$.
Since $\xi_\lambda(p, q, r) = L_\lambda(e(p, q, r)) \in L_\lambda(\mathbb{N})$,
every basic neighbourhood of $(\lambda + p, q)$ meets $S$, so
$(\lambda + p, q) \in \overline{S}$.

*Inductive step ($\mu > \lambda$).* Assume that every point $(\alpha, q)$ with
$\lambda \le \alpha < \mu$ and $q \ge k$ lies in $\overline{S}$, and consider a
point $(\mu + p, q)$ with $q \ge k$ and a basic neighbourhood
$V_r(\mu + p, q)$. Because $L_\mu : \mathbb{N} \to \mu$ is strictly increasing
with supremum $\mu > \lambda$, we have $L_\mu(m) \ge \lambda$ for all
sufficiently large $m \in \mathbb{N}$. Since $e : \mathbb{N}^3 \to \mathbb{N}$
is a bijection, $e(p, q, n)$ takes arbitrarily large values as $n \ge r$ varies,
so there is $n \ge r$ with $\xi_\mu(p, q, n) = L_\mu(e(p, q, n)) \ge \lambda$.
Because $k \le q$, the centre $c = (\xi_\mu(p, q, n), k)$ belongs to
$K_{p,q,n,k} \subseteq V_r(\mu + p, q)$. By the inductive hypothesis,
$c \in \overline{S}$; since $V_r(\mu + p, q)$ is an open neighbourhood of $c$,
it meets $S$. Thus $(\mu + p, q) \in \overline{S}$.

Every point of $R(\lambda, k)$ lies in an ordinal block $[\mu, \mu + \omega)$
with $\mu \ge \lambda$ and has height at least $k$, so
$R(\lambda, k) \subseteq \overline{S}$.

Finally, let $A \subseteq X$ be uncountable. Since $X = \bigcup_{k \in \mathbb{N}} (\omega_1 \times \{k\})$,
some horizontal line $\omega_1 \times \{k\}$ meets $A$ in an uncountable set. By
the guessing property of the ladder system $(L_\lambda)$, there is a nonzero
countable limit ordinal $\lambda$ with $L_\lambda(\mathbb{N}) \times \{k\} \subseteq A$,
and hence $R(\lambda, k) \subseteq \overline{L_\lambda(\mathbb{N}) \times \{k\}} \subseteq \overline{A}$. $\blacksquare$
