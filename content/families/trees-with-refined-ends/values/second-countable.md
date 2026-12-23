---
property: second-countable
when: [ends, second-countable]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.secondCountableTopology
lean_proof: "letI := h_second_countable.1; TopologyByExample.EndTree.Space.secondCountableTopology h_ends h_second_countable.2"
---
Let $\mathcal V$ and $\mathcal W$ be countable bases of $K$ and $Y$. The base $\mathcal W$ is not empty, because $Y$ is not empty. For $V\in\mathcal V$ and $W\in\mathcal W$ let $G(V,W)=(V\setminus E)\cup(V\cap j(W))$. This set is open in the refined topology. Let $U$ be open in the refined topology, and let $p\in U$. There is a set $V\in\mathcal V$ with $p\in V$ and $V\setminus E\subseteq U$. If $p=j(y)$, we choose $W\in\mathcal W$ with $y\in W$ and $j(W)\subseteq U$. Then $p\in G(V,W)\subseteq U$. If $p\notin E$, we may choose $V$ so that $V\cap E=\varnothing$. Then $p\in G(V,W)=V\subseteq U$ for every $W\in\mathcal W$. So the sets $G(V,W)$ form a countable base. $\blacksquare$
