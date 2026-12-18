---
value: true
status: lean
lean: instance
---
Each finite word has a clopen singleton, since every branch eventually
avoids that word. For $i\in\{0,1\}$ let $D_i$ consist of $p_i$ and
all words containing the bit $i$. This is open since every branch
assigned to $p_i$ contains $i$.

Given an open neighbourhood $U$ of $p_i$, put $V=U\cap D_i$. No
finite word outside $V$ belongs to its closure. Every neighbourhood
of $p_{1-i}$ contains arbitrarily long prefixes of the constant
branch with value $1-i$, all outside $\overline V$. Thus $p_{1-i}$
is outside the interior of $\overline V$, so $V$ is regular open.
$\blacksquare$
