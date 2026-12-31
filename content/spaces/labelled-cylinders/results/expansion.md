---
name: Local countability fails on every dense set of words
order: 15
status: lean
lean: TopologyByExample.LabelledCylinders.expansion
---
## Statement

For each point $p$ of the [closed discrete set $P$](closed-layers.md),
choose an open neighbourhood $U_p$ and a number $f(p)\in\mathbb N$.
Let $G$ be dense in the word space $D$. Then there are $d\in G$ and
$k\in\mathbb N$ such that every cylinder $[d]_m$ meets $U_p$ for
uncountably many $p$ with $f(p)\le k$.

## Proof

Suppose otherwise. Build successive words $d_i\in G$ and positive
lengths $m_i$ such that only countably many $p$ with $f(p)\le i$
have $U_p$ meeting $[d_i]_{m_i}$. After each choice, exclude the
first letter of $d_i$ from later choices. For each of the countably
many such $p=p_s$, also exclude the first letters of all centres
of $s$. At the next step only countably many letters are excluded.
A word of $G$ with a new first letter exists by density, and the
assumed failure of the conclusion gives the required length.

These words and lengths form a row $r$ splitting at $0$. By
[maximality](tails.md), some $s\in M$ has every tail meeting every
tail of $r$. The row $s$ must split at $0$, since otherwise it has
a fixed first letter, eventually avoided by $r$.

Now $p=p_s\in P$, so $U_p$ contains a tail of $s$. That tail meets
some $C_{r,i}$ with $i\ge f(p)$. Thus $U_p$ meets $[d_i]_{m_i}$.
By construction every later centre of $r$ avoids the first letters
of all centres of $s$. The tail $V_{r,i+1}$ therefore misses every
cell of $s$, a contradiction. $\blacksquare$
