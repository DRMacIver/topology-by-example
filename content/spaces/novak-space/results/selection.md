---
name: Size of the eligible sets
status: lean
lean: TopologyByExample.NovakAccumulation.cardinal_eligible
---
## Statement

For every countably infinite $B \subseteq \beta\mathbb{N}$, the set $\overline{B} \setminus (B \cup D)$ has cardinality $2^{\mathfrak{c}}$, where $\overline{B}$ is the closure of $B$ in $\beta\mathbb{N}$.

## Proof

We show that every infinite closed subset $F \subseteq \beta\mathbb{N}$ has cardinality $2^{\mathfrak{c}}$.

*Step 1: a sequence separated by pairwise disjoint subsets of $\mathbb{N}$.* Set $S_0 = \mathbb{N}$ and $F_0 = F$. Recursively, given $S_n \subseteq \mathbb{N}$ such that $F_n = F \cap \widehat{S_n}$ is infinite, choose two distinct ultrafilters $u, v \in F_n$ and a set $A \subseteq S_n$ with $A \in u$ and $A \notin v$. Then $F_n \cap \widehat{A}$ and $F_n \cap \widehat{S_n \setminus A}$ partition $F_n$ into two nonempty sets, at least one of which is infinite. Pick $C_n \in \{A, S_n \setminus A\}$ so that $F_n \cap \widehat{C_n}$ is nonempty and $F_n \cap \widehat{S_n \setminus C_n}$ is infinite. Choose $x_n \in F_n \cap \widehat{C_n}$, and put $S_{n+1} = S_n \setminus C_n$ and $F_{n+1} = F \cap \widehat{S_{n+1}}$. By construction, the sets $C_0, C_1, \dots \subseteq \mathbb{N}$ are pairwise disjoint, and $x_n \in F \cap \widehat{C_n}$ (so $C_n \in x_n$) for every $n \in \mathbb{N}$.

*Step 2: an injection from $\beta\mathbb{N}$ into $F$.* Since $\beta\mathbb{N}$ is compact Hausdorff, the map $\hat{n} \mapsto x_n$ on $D$ extends continuously to a map $\Phi : \beta\mathbb{N} \to \beta\mathbb{N}$. Because $D$ is dense in $\beta\mathbb{N}$ and $F$ is closed in $\beta\mathbb{N}$, we have $\Phi(\beta\mathbb{N}) \subseteq F$. To see that $\Phi$ is injective, let $u, v \in \beta\mathbb{N}$ be distinct, and choose $E \subseteq \mathbb{N}$ with $E \in u$ and $\mathbb{N} \setminus E \in v$. Put $W = \bigcup_{n \in E} C_n$. For every $n \in E$ we have $C_n \subseteq W$ and hence $\Phi(\hat{n}) = x_n \in \widehat{W}$; since $u \in \overline{\{\hat{n} : n \in E\}}$ and $\widehat{W}$ is closed, continuity gives $\Phi(u) \in \widehat{W}$. For every $n \notin E$, pairwise disjointness makes $C_n$ disjoint from $W$, so $\Phi(\hat{n}) = x_n \in \widehat{\mathbb{N} \setminus W} = \beta\mathbb{N} \setminus \widehat{W}$; since $v \in \overline{\{\hat{n} : n \notin E\}}$ and $\beta\mathbb{N} \setminus \widehat{W}$ is closed, continuity gives $\Phi(v) \notin \widehat{W}$. Hence $\Phi(u) \ne \Phi(v)$.

Since $|\beta\mathbb{N}| = 2^{\mathfrak{c}}$, this gives $|F| \ge 2^{\mathfrak{c}}$, and $F \subseteq \beta\mathbb{N}$ gives the reverse inequality. Applying this to $F = \overline{B}$ shows $|\overline{B}| = 2^{\mathfrak{c}}$; removing the countable set $B \cup D$ leaves cardinality $2^{\mathfrak{c}}$. $\blacksquare$
