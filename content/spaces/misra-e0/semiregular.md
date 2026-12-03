---
value: true
status: lean
lean: instance
---
## Proof

We show that every open neighbourhood of any point contains a regular open neighbourhood of that point.

*At a cell.* Every cell singleton is open, and also closed since $E_0$ is [Hausdorff](t2.md). Being clopen, it is regular open.

*At a row point.* Let $U$ be an open neighbourhood of $c_\alpha$, and put $V = U \cap R_\alpha$. Then $V$ is open and contains $c_\alpha$. Moreover, $V$ is closed: every point outside $R_\alpha$ has an open neighbourhood disjoint from $R_\alpha$ (its singleton if it is a cell, $R_\gamma$ if it is $c_\gamma$ with $\gamma \ne \alpha$, and $A(\alpha)$ or $B(\alpha)$ if it is $a$ or $b$), while any point of $R_\alpha \setminus V$ is a cell, whose singleton is disjoint from $V$. Thus $V$ is clopen, hence regular open.

*At an apex.* Let $U$ be an open neighbourhood of $a$, and put
$$V = \{a\} \cup \bigl(U \cap \{a_{\alpha\beta} : \alpha, \beta < \omega_1\}\bigr).$$
Then $V \subseteq U$ is an open neighbourhood of $a$. We show that $\operatorname{int}(\overline{V}) = V$, so $V$ is regular open. Since $V$ is open, $V \subseteq \operatorname{int}(\overline{V})$. Conversely:

- The open neighbourhood $B(0)$ of $b$ is disjoint from $V$, so $b \notin \overline{V}$.
- Any cell $x \notin V$ has open singleton $\{x\}$ disjoint from $V$, so $x \notin \overline{V}$.
- For any row point $c_\alpha$, every open neighbourhood $W$ of $c_\alpha$ contains cells $b_{\alpha\beta}$ on the $b$-sheet, none of which belongs to $\overline{V}$. Hence $W \not\subseteq \overline{V}$, so $c_\alpha \notin \operatorname{int}(\overline{V})$.

Therefore $\operatorname{int}(\overline{V}) \subseteq V$, and $V$ is regular open. Exchanging the roles of $a$ and $b$ (together with the $a$- and $b$-sheets) gives the same conclusion at $b$. Thus the regular open sets form a base for $E_0$. $\blacksquare$
