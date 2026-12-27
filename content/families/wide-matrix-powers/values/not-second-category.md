---
property: second-category
value: false
when: [nonempty]
status: lean
lean: TopologyByExample.PowerRows.meagre_power
lean_proof: "not_not.mpr (TopologyByExample.PowerRows.meagre_power m A)"
---
For $n<\omega$ put $C_n=\{x\in J:x\cap\omega=\{n\}\}$. Consider
the countable family of one-cone conditions prescribing a constant
bit on some $C_n$, with both choices of bit allowed.

Every realizable condition $p$ is compatible with one of these.
Each cone in $p$ of height greater than $\omega$ meets at most one
$C_n$. Choose $n$ avoiding the finitely many exceptions. Every cone
in $p$ meeting $C_n$ now contains $C_n$. Given a row realizing $p$,
make it constant on $C_n$ with its value at $\{n\}$. This preserves
all requirements of $p$.

Thus all sufficiently late rows are constant on some $C_n$. Each
$C_n$ is infinite, so the closed set of rows taking a specified bit
there has empty interior. Indeed, by [density](../results/density.md)
any nonempty open set allows either bit at all but finitely many
columns. The countably many remaining rows form a meagre set since
the same argument rules out isolated points. This proves $X_M$ is
meagre. A coordinate projection is continuous and open, so its
inverse images of nowhere dense sets are nowhere dense. $\blacksquare$
