# Multiplicative completion brief: 28-property study (`connectedness-separation-covering`)

Prepared 3 December 2026 from the paused checkpoint in
[`notes/ROADMAP.md`](../ROADMAP.md) and [`plans/unified-completion.md`](../../plans/unified-completion.md).

## Starting state (verified)

Computed directly from [`content/slices/connectedness-separation-covering.md`](../../content/slices/connectedness-separation-covering.md)
and [`content/certificates/connectedness-separation-covering/manifest.json`](../../content/certificates/connectedness-separation-covering/manifest.json):

- **1,077** canonical candidates
- **454** ZFC checked witnesses + **30** additional conditional witnesses (15 `diamond`, 8 `binary-souslin-tree`, 7 `club-guessing-star`) = **484** resolved
- **593** unresolved candidates remaining

Exact structural breakdown of the **593** remaining candidates (verified by direct membership count):

| Axis | Remaining | Share of 593 |
|---|---:|---:|
| Connected (`connected = 1`) | 534 | 90.1% |
| Disconnected (`connected = 0`) | 59 | 9.9% |
| Not $T_0$ (`t0 = 0`) | 165 | 27.8% |
| $T_0$ and not $T_1$ (`t0 = 1, t1 = 0`) | 205 | 34.6% |
| $T_1$ and not $T_2$ (`t1 = 1, t2 = 0`) | 47 | 7.9% |
| Hausdorff (`t2 = 1`) | 176 | 29.7% |
| Biconnected (`biconnected = 1`, of which 103 are not $T_2$) | 148 | 25.0% |
| Scattered (`scattered = 1`, of which 86 are connected `T0 & ~T1`) | 108 | 18.2% |
| Not countably metacompact (`countably-metacompact = 0`) | 312 | 52.6% |

### Structural diagnosis

1. **Missing multiplicative algebra for connected spaces.** Disjoint sum (`sum`) resolved 239 of 298 disconnected patterns by freely combining separation, covering, and local-connectedness witnesses. Connected spaces (90.1% of the remaining gap) currently rely on `product`, which breaks `normal`, `completely-normal`, `perfectly-normal`, `biconnected`, `has-dispersion-point`, and `scattered`.
2. **Non-$T_1$ dominance.** 370 of the 593 remaining rows (62.4%) fail $T_1$, including 165 failing $T_0$ and 205 in `T0 & ~T1`.
3. **Unexploited obstructions and registered-operator gaps.** Several elementary ZFC implications are not yet in `content/theorems/`, and several already-proved or elementary transfer lemmas for `uniform-cone`, `pathless-cone`, and `product` are not yet wired into `content/theorems/`.

## Programme of four batches

### Batch A — Pure ZFC obstruction theorems (and two decisive theorem hunts)

#### A1. Three elementary ZFC implications (verified against all 484 resolved rows; proof arguments checked, Lean formalisation to do)

| ID | Statement | Remaining rows eliminated | Candidate count |
|---|---|---:|---:|
| **O1** | `regular ∧ connected ∧ locally-arc-connected → arc-connected` | **11** | 1,077 → 1,066 |
| **O2** | `normal ∧ strongly-connected ∧ locally-arc-connected → arc-connected` | **8** | 1,066 → 1,058 |
| **O3** | `t0 ∧ normal ∧ strongly-connected ∧ biconnected ∧ ¬has-dispersion-point → completely-normal ∧ locally-connected ∧ locally-path-connected ∧ scattered ∧ countably-metacompact` (via $|X| \le 3$) | **23** | 1,058 → 1,035 |
| **Total (disjoint union)** | | **42** | **1,077 → 1,035** |

Proof outlines:
- **O1**: Use `SeparationQuotient X` (regular $\Rightarrow$ $T_2$ quotient, induced topology). Distinct points in the same fibre lie in any open arc-connected neighbourhood of one of them; distinct fibres are joined by an arc in the path-connected Hausdorff quotient, lifted pointwise to an injective continuous map.
- **O2**: `NormalSpace` + `StronglyConnectedSpace` implies `UltraconnectedSpace` (already in library via Urysohn's lemma). Any two points share a point $z \in \overline{\{x\}} \cap \overline{\{y\}}$, and any open arc-connected neighbourhood $V \ni z$ contains both $x$ and $y$.
- **O3**: Ultraconnected + $T_0$ gives an upward-directed specialization partial order. If $|X| \ge 4$:
  - *No maximum:* pick $a_0 \prec a_1$; then $\{a_0, a_1\}$ and $X \setminus \{a_0, a_1\}$ are both connected of size $\ge 2$, contradicting `BiconnectedSpace`.
  - *Unique maximum $p$:* every subset containing $p$ is connected; if $Y := X \setminus \{p\}$ is not totally disconnected, biconnectedness forces $Y$ itself to be connected of size $\ge 3$ with no proper connected subset of size $\ge 2$, contradicting the Kuratowski separation lemma ($U \cup \{q\}$ is connected when $Y \setminus \{q\} = U \sqcup V$).
  Thus $|X| \le 3$ (finite, hence `scattered` since $T_0$, `countably-metacompact`, `locally-connected`, `locally-path-connected`, and `completely-normal` via explicit inspection of finite $T_0$ ultraconnected posets of size $\le 3$: only the 3-element chain has no dispersion point).

#### A2. Two targeted obstruction hunts (expected leads; settle either direction)
- **H1:** `normal ∧ connected ∧ scattered → strongly-connected`? Currently **28** remaining rows, 0 resolved, 0 in π-Base. Rank 2 is provably impossible; check whether higher Cantor–Bendixson ranks are also impossible (eliminating 28 rows) or admit a counterexample (unlocking up to ~42 rows via Wedge Sum).
- **H2:** `biconnected ∧ t1 ∧ path-connected → discrete` (i.e. $|X| \le 1$)? Currently **6** remaining rows, 0 resolved, 0 in π-Base.

**Files (Batch A):**
- Lean: `lean/TopologyByExample/Theorems/ArcObstructions.lean`, `lean/TopologyByExample/Theorems/UltraconnectedBiconnected.lean` (plus any H1/H2 theorem module), imported by `lean/TopologyByExample.lean`.
- Content: new `content/theorems/*.md` records following `content/STYLE.md`.
- Source crosswalk: update `data/crosswalks/content--sources/differences.yaml` when the study candidate projection changes.

---

### Batch B — Complete transfer rules on existing operators (zero new operators, zero new spaces)

Verified missing evaluations on existing recipes (`evaluate()` returns unknowns):
- `uniform-cone(mysior-space)`: 6 unknowns (`functionally-hausdorff`, `completely-regular`, `normal`, `completely-normal`, `perfectly-normal`, `countably-metacompact`). Note `UniformCone.countablyMetacompactSpace` is already proved in `Theorems/UniformConeMetacompact.lean` and not yet registered in `content/theorems/`.
- `uniform-cone(double-pointed-reals)`: 3 unknowns (`arc-connected`, `locally-path-connected`, `locally-arc-connected`).
- `pathless-cone(mysior-space)`: 5 unknowns (`urysohn`, `functionally-hausdorff`, `regular`, `completely-regular`, `countably-metacompact`).
- `product(double-pointed-reals, indiscrete-pair)`: unknown `locally-arc-connected`.
- `product(integer-broom, product(unit-interval, unit-interval))`: unknown `normal` (Dowker's theorem for `normal ∧ countably-metacompact` $\times$ compact metrizable).

Deliverables:
1. **Closed-base reflection transfers** for `uniform-cone` and `pathless-cone` (via closed embedding $X \hookrightarrow C_u(X)$ / $X \hookrightarrow C_K(X)$): reflects all closed-hereditary properties (`t0`, `t1`, `t2`, `urysohn`, `functionally-hausdorff`, `regular`, `completely-regular`, `normal`, `completely-normal`, `perfectly-normal`, `countably-metacompact`).
2. **Forward transfers** for `uniform-cone` (`t0`, `t1`, `urysohn`, `functionally-hausdorff`, `completely-regular`, unconditional `arc-connected` for all nonempty $X$, `locally-path-connected`, `locally-arc-connected`, `countably-metacompact`) and `pathless-cone` (`t0`, `t1`, `urysohn`, `functionally-hausdorff`, `regular`, `locally-connected`, `countably-metacompact`).
3. **Product transfers**: `countably-metacompact` with compact factor, Dowker normality (`normal ∧ countably-metacompact` $\times$ compact metrizable), `locally-arc-connected` with indiscrete pair / `[0,1]^2`, and `arc-connected` with `[0,1]^2`.

**Expected impact (simulation):** **+38 remaining rows** directly from existing spaces, plus unlocks deeper search compositions.

---

### Batch C — Two universal multiplicative operators (zero new seed spaces)

1. **Closed-Point Wedge Sum** (`wedge`, $X \vee Y$)
   - **Auxiliary condition/property:** `has-closed-point` (secondary property or condition: $\exists x \in X,\, \text{IsClosed } \{x\}$, implied automatically by `t1 ∧ nonempty`, by `open-extension`, and preserved by `product`, `sum`, `uniform-cone`, `pathless-cone`, `wedge`).
   - **Definition:** Canonical choice of closed basepoints $x_0 \in X, y_0 \in Y$ (or quotient $(X \sqcup Y) / (x_0 \sim y_0)$ via `Classical.choose` when `HasClosedPoint X` and `HasClosedPoint Y`, with `Unit` fallback otherwise, so the operator is a pure arity-2 topological operator `Wedge X Y` compatible with the existing recipe/search/Lean export framework!).
   - **Dispersion-point mode** (`dispersion-wedge`, or specialized theorems when both factors satisfy `HasDispersionPoint`—noting every dispersion point in a $T_1$ space is closed, and in general we can define `DispersionWedge X Y` gluing chosen dispersion points): preserves `has-dispersion-point` and `biconnected` while taking the exact conjunction of separation, local connectedness, and `countably-metacompact`.
   - **Transfer rules (all `iff-all` when both factors have closed basepoints):** all 10 separation axioms (`t0`–`perfectly-normal`), `connected`, `path-connected`, `arc-connected`, `locally-connected`, `locally-path-connected`, `locally-arc-connected`, `strongly-connected`, `totally-path-disconnected`, `scattered`, `metrizable`, `completely-metrizable`, `countably-metacompact`; forces `~biconnected`, `~has-dispersion-point` when neither factor has a dispersion point (or when factors are nontrivial non-dispersion).
2. **Single-Point Indiscrete Blow-Up** (`point-blowup` / tail & circle variants: `indiscrete-tail-blowup`, `indiscrete-loop-blowup`, or unary `PointBlowUp` combined with `wedge` + `unit-interval` / `circle`)
   - **Definition:** Given a space $X$ with a chosen point $p \in X$, form $X \cup \{p'\}$ with topology induced by the retraction $r : X \cup \{p'\} \to X$ sending $p' \mapsto p$.
   - **Transfer rules:** kills `t0`–`functionally-hausdorff`, `biconnected`, `has-dispersion-point`, `totally-path-disconnected`–`discrete`, `metrizable`, `completely-metrizable`; preserves `regular`, `completely-regular`, `normal`, `completely-normal`, `perfectly-normal`, `connected`, `path-connected`, `locally-connected`, `locally-path-connected`, `strongly-connected`, `countably-metacompact`.
   - Applied specifically to attaching an indiscretely blown-up tail `[0,1]` (forcing `~arc-connected`, `~locally-arc-connected`) or blown-up circle `S^1` (preserving `arc-connected`, forcing `~locally-arc-connected`), it sweeps the `~T0` regular/normal `PC ∧ ~AC` and `AC ∧ LPC ∧ ~LAC` strata cleanly.

**Expected combined impact of Batches A + B + C (simulation, zero new seed spaces):**
- **42** obstructions + **~150–186** new witnesses from existing spaces = **~190–228 / 593 remaining rows (32–38%)**, moving study coverage from **484 / 1,077 (44.9%)** to **~675–712 / 1,077 (~63–66%)**.

---

### Milestone checkpoint (after Batches A–C)

Before launching Batch D:
1. Run bounded study search + conditional replay (`tools/study_update.py`, `tools/study_conditional.py`) to harvest every row unlocked by Batches A–C.
2. Regenerate canonical manifests and Lean certificates (`tools/gen_content_check.py`, `tools/study_certificate_bundle.py`).
3. Run clean own-library Lean build (`rm -rf lean/.lake/build && lake build --wfail`), full `lake lint`, and full `pytest`.
4. Commit and push checkpoint, then recompute the refreshed greedy seed ranking on the remaining ~365 rows.

---

### Batch D — High-leverage connected seeds & operators (forecast on top of Batches A–C)

Selected by greedy marginal coverage over the remaining ~365 rows after Batches A–C (expected forecasts; re-ranked after Milestone checkpoint):

1. **D1. Engelking 2.7.17(b) / Hewitt–Jones Condensation Operator + locally connected regular non-CR seeds** (forecast **+60 to +78 rows**):
   - Finish the [connected long-plank pilot](connected-long-plank-pilot.md) profile and a locally arc-connected regular non-FH variant (plus a pathless lexicographic-plank variant).
   - Formalize the condensation operator taking a regular $(X, a, b)$ with $f(a)=f(b)$ to a strongly connected regular space preserving local connectedness / path-connectedness / arc-connectedness / total path-disconnectedness.
2. **D2. Connected scattered non-$T_1$ operator $\operatorname{Scat}(Y)$ + free ultrafilter $T_1 \neg T_2$ biconnected seeds** (forecast **+30 to +50 rows**):
   - $\operatorname{Scat}(Y)$ on $Y \times \{0, 1\}$ with $Y \times \{0\}$ isolated and basic neighbourhoods $\{(y, 1)\} \cup (U \times \{0\})$ yields connected, scattered, $T_0 \neg T_1$, not strongly connected, not path-connected spaces.
   - Free ultrafilter space $(\mathbb{R}, \emptyset \cup \mathcal{F})$ yields `T1, ~T2, connected, locally-connected, biconnected, ~has-dispersion-point, strongly-connected, countably-metacompact`.
   - Dispersion-point wedge seeds (a `~CM` dispersion-point seed and a `~Str` regular dispersion-point seed).
3. **D3. Completely normal ($T_5$) connected locally-arc-connected `~CM` Dowker seed** (conditional axiom acceptable; forecast **+19 rows**).

## Validation budget and rules

Follow [`plans/unified-completion.md`](../../plans/unified-completion.md#study-workflow-and-validation-budget):
- Preserve Lean build caches during batch development; compile changed module endpoints (`lake build TopologyByExample.<Module>`) and run targeted environment lint (`lake lint -- --no-build TopologyByExample.<Module>`).
- Keep all prose strictly compliant with [`content/STYLE.md`](../../content/STYLE.md) (no project-internal framing, no Lean/Mathlib talk, no inline citations).
- Run one clean own-library build (`rm -rf lean/.lake/build && lake build --wfail`), full `lake lint`, and one full `pytest` at each integration checkpoint before pushing.
- Never modify Mathlib pin or build Mathlib from source.

This brief was written by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
