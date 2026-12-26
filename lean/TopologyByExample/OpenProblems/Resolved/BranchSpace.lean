/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Spaces of finite and infinite sequences given by a family of branches

Let `t` be a family of sequences of points of the Cantor set. The points of the space `Pt t` are
these sequences (the branches) and their finite initial segments (the nodes). The branches and the
nodes carry their separable metrizable product topologies, and a neighbourhood of a branch `b` in
`Pt t` also contains all nodes that extend some initial segment of `b`.

The space is Hausdorff and sequential. If for each countable partition of the branches some node
`s` has uncountably many immediate successors on branches in the first `|s|` parts, then the space
is not a quotient `s`-image of a locally separable metric space (`not_quotient`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BranchSpace

open SpmAndArxivSurveys

/-! ### Sequences of points of the Cantor set -/

/-- The two sequences agree in the first `N` places of the first `N` terms. -/
def Agree (N : ℕ) (x y : ℕ → ℕ → Bool) : Prop := ∀ i < N, ∀ j < N, x i j = y i j

theorem Agree.mono {M N : ℕ} {x y : ℕ → ℕ → Bool} (h : Agree N x y) (hMN : M ≤ N) :
    Agree M x y := fun i hi j hj ↦ h i (hi.trans_le hMN) j (hj.trans_le hMN)

theorem isClopen_agree {p : (ℕ → ℕ → Bool) → Prop} (N : ℕ) (y : ℕ → ℕ → Bool) :
    IsClopen {z : Subtype p | Agree N z.val y} := by
  have h : {z : Subtype p | Agree N z.val y} =
      ⋂ i ∈ Iio N, ⋂ j ∈ Iio N, {z | z.val i j = y i j} := by
    ext z
    simp only [Agree, mem_ofPred_eq, mem_iInter, mem_Iio]
  rw [h]
  refine (finite_Iio N).isClopen_biInter fun i _ ↦ (finite_Iio N).isClopen_biInter fun j _ ↦ ?_
  exact (isClopen_discrete {y i j}).preimage
    ((continuous_apply j).comp ((continuous_apply i).comp continuous_subtypeVal))

theorem exists_agree {p : (ℕ → ℕ → Bool) → Prop} {U : Set (Subtype p)} (hU : IsOpen U)
    {y : Subtype p} (hy : y ∈ U) : ∃ N, ∀ z : Subtype p, Agree N z.val y.val → z ∈ U := by
  by_contra! h
  choose z hz hzU using h
  have hlim : Tendsto z atTop (𝓝 y) := by
    refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun i ↦ tendsto_pi_nhds.mpr fun j ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop (max i j)] with N hN
    exact (hz N i ((le_max_left i j).trans_lt hN) j ((le_max_right i j).trans_lt hN)).symm
  obtain ⟨N, hN⟩ := (hlim.eventually (hU.mem_nhds hy)).exists
  exact hzU N hN

variable {I : Type} (t : I → ℕ → ℕ → Bool)

/-- The branch with index `d`. We put `true` in front of each term. -/
def branch (d : I) (n : ℕ) : ℕ → Bool := fun j ↦ Nat.casesOn j true (t d n)

/-- The branches. -/
abbrev Branch : Type := {b : ℕ → ℕ → Bool // ∃ d, b = branch t d}

/-- The initial segments of the branches, continued by zeros. -/
abbrev Node : Type :=
  {y : ℕ → ℕ → Bool // ∃ d k, y = fun n ↦ if n < k then branch t d n else fun _ ↦ false}

/-- The space of nodes and branches. -/
inductive Pt : Type
  /-- The nodes. -/
  | node : Node t → Pt
  /-- The branches. -/
  | br : Branch t → Pt

variable {t}

/-- The node extends the first `m` terms of the branch. -/
def Pre (b : Branch t) (m : ℕ) (y : Node t) : Prop := ∀ i < m, y.val i = b.val i

theorem Pre.mono {b : Branch t} {m n : ℕ} {y : Node t} (h : Pre b n y) (hmn : m ≤ n) :
    Pre b m y := fun i hi ↦ h i (hi.trans_le hmn)

theorem Branch.head (b : Branch t) (n : ℕ) : b.val n 0 = true := by
  obtain ⟨_, d, rfl⟩ := b
  rfl

theorem Node.exists_length (y : Node t) : ∃ k, y.val k 0 = false := by
  obtain ⟨_, d, k, rfl⟩ := y
  exact ⟨k, by simp⟩

theorem not_pre {b : Branch t} {y : Node t} {k m : ℕ} (hk : y.val k 0 = false) (hm : k < m) :
    ¬ Pre b m y := fun h ↦ by
  have h1 := congrFun (h k hm) 0
  rw [hk, b.head] at h1
  exact Bool.noConfusion h1

/-- A set is open if its traces on the nodes and on the branches are open, and it contains with
each branch all nodes that extend some initial segment. -/
instance : TopologicalSpace (Pt t) where
  IsOpen U := IsOpen (Pt.node ⁻¹' U) ∧ IsOpen (Pt.br ⁻¹' U) ∧
    ∀ b, Pt.br b ∈ U → ∃ m, ∀ y, Pre b m y → Pt.node y ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, hU.2.1.inter hV.2.1, fun b hb ↦ ?_⟩
    obtain ⟨m, hm⟩ := hU.2.2 b hb.1
    obtain ⟨n, hn⟩ := hV.2.2 b hb.2
    exact ⟨max m n, fun y hy ↦ ⟨hm y (hy.mono (le_max_left _ _)),
      hn y (hy.mono (le_max_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1
    · rintro b ⟨U, hU, hb⟩
      obtain ⟨m, hm⟩ := (hS U hU).2.2 b hb
      exact ⟨m, fun y hy ↦ ⟨U, hU, hm y hy⟩⟩

theorem isOpen_pt {U : Set (Pt t)} : IsOpen U ↔ IsOpen (Pt.node ⁻¹' U) ∧
    IsOpen (Pt.br ⁻¹' U) ∧ ∀ b, Pt.br b ∈ U → ∃ m, ∀ y, Pre b m y → Pt.node y ∈ U := Iff.rfl

theorem node_injective : Function.Injective (Pt.node (t := t)) := fun _ _ h ↦ Pt.node.inj h

theorem continuous_node : Continuous (Pt.node (t := t)) := ⟨fun _ h ↦ h.1⟩

theorem continuous_br : Continuous (Pt.br (t := t)) := ⟨fun _ h ↦ h.2.1⟩

/-- The sequence that belongs to a point. -/
def seq : Pt t → ℕ → ℕ → Bool
  | .node y => y.val
  | .br b => b.val

theorem continuous_seq : Continuous (seq (t := t)) := by
  refine ⟨fun U hU ↦ isOpen_pt.mpr ⟨hU.preimage continuous_subtypeVal,
    hU.preimage continuous_subtypeVal, fun b hb ↦ ?_⟩⟩
  by_contra! h
  choose y hy hyU using h
  have hlim : Tendsto (fun m ↦ (y m).val) atTop (𝓝 b.val) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with m hm
    exact (hy m i hm).symm
  obtain ⟨m, hm⟩ := (hlim.eventually (hU.mem_nhds hb)).exists
  exact hyU m hm

theorem seq_injective : Function.Injective (seq (t := t)) := by
  have h1 (y : Node t) (b : Branch t) (h : y.val = b.val) : False := by
    obtain ⟨k, hk⟩ := y.exists_length
    rw [h, b.head] at hk
    exact Bool.noConfusion hk
  rintro (y | b) (z | c) h
  · exact congrArg Pt.node (Subtype.ext h)
  · exact (h1 _ _ h).elim
  · exact (h1 _ _ h.symm).elim
  · exact congrArg Pt.br (Subtype.ext h)

instance : T2Space (Pt t) := .of_injective_continuous seq_injective continuous_seq

/-- Nodes that extend longer and longer initial segments of a branch converge to it. -/
theorem tendsto_of_pre {b : Branch t} {y : ℕ → Node t} (hy : ∀ m, Pre b m (y m)) :
    Tendsto (fun m ↦ Pt.node (y m)) atTop (𝓝 (.br b)) := by
  refine tendsto_nhds.mpr fun U hU hb ↦ ?_
  obtain ⟨m, hm⟩ := (isOpen_pt.mp hU).2.2 b hb
  filter_upwards [eventually_ge_atTop m] with k hk
  exact hm _ ((hy k).mono hk)

instance : SequentialSpace (Pt t) := ⟨fun A hA ↦ by
  rw [← isOpen_compl_iff]
  have h1 {T : Type} [TopologicalSpace T] [SequentialSpace T] {f : T → Pt t} (hf : Continuous f) :
      IsClosed (f ⁻¹' A) := (hA.preimage hf.seqContinuous).isClosed
  refine isOpen_pt.mpr ⟨(h1 continuous_node).isOpen_compl, (h1 continuous_br).isOpen_compl,
    fun b hb ↦ ?_⟩
  by_contra! h
  choose y hy hyA using h
  exact hb (hA (fun m ↦ not_notMem.mp (hyA m)) (tendsto_of_pre hy))⟩

/-- A set of nodes that misses the nodes above some initial segment of `b` is closed if adding
`b` makes it closed. -/
theorem isClosed_of_insert {b : Branch t} {C : Set (Pt t)} (hC : ∀ c, Pt.br c ∉ C) {m : ℕ}
    (hm : ∀ y, Pre b m y → Pt.node y ∉ C) (h : IsClosed (insert (.br b) C)) : IsClosed C := by
  obtain ⟨h1, -, h3⟩ := isOpen_pt.mp h.isOpen_compl
  refine isOpen_compl_iff.mp (isOpen_pt.mpr ⟨?_, ?_, fun c _ ↦ ?_⟩)
  · convert h1 using 1
    ext y
    simp
  · convert isOpen_univ using 1
    exact eq_univ_of_forall hC
  · by_cases hcb : c = b
    · exact ⟨m, hcb ▸ hm⟩
    · obtain ⟨n, hn⟩ := h3 c fun hc ↦ hc.elim (fun h ↦ hcb (Pt.br.inj h)) (hC c)
      exact ⟨n, fun y hy hyC ↦ hn y hy (.inr hyC)⟩

/-- Nodes that converge to a branch extend each of its initial segments from some point on. -/
theorem eventually_pre {w : ℕ → Node t} {b : Branch t}
    (h : Tendsto (fun j ↦ Pt.node (w j)) atTop (𝓝 (.br b))) (m : ℕ) :
    ∀ᶠ j in atTop, Pre b m (w j) := by
  by_contra hno
  obtain ⟨φ, hφ, hφw⟩ := extraction_of_frequently_atTop (not_eventually.mp hno)
  have h' := h.comp hφ.tendsto_atTop
  have hC : IsClosed (range fun j ↦ Pt.node (w (φ j))) := by
    refine isClosed_of_insert (b := b) (m := m) ?_ ?_ h'.isCompact_insert_range.isClosed
    · rintro c ⟨j, hj⟩
      cases hj
    · rintro y hy ⟨j, hj⟩
      exact hφw j (node_injective hj ▸ hy)
  obtain ⟨j, hj⟩ := hC.mem_of_tendsto h' (Eventually.of_forall fun j ↦ mem_range_self j)
  cases hj

/-! ### No locally separable model -/

section

variable {N : Type} [MetricSpace N] {g : N → Pt t} {v : N → Set N}

/-- The set `v a` contains a point over `b` in the closure of the points over nodes. -/
private def Active (g : N → Pt t) (v : N → Set N) (b : Branch t) (a : N) : Prop :=
  ∃ z ∈ v a, g z = .br b ∧ z ∈ closure (g ⁻¹' range Pt.node)

private theorem exists_level (hq : IsQuotientMap g) (hvo : ∀ a, IsOpen (v a))
    (hvc : ⋃ a, v a = univ) (b : Branch t) :
    ∃ n, ∀ y, Pre b n y → ∃ a, Active g v b a ∧ Pt.node y ∈ g '' v a := by
  by_contra! hno
  choose y hy hya using hno
  let C : Set (Pt t) := range fun n ↦ .node (y n)
  have hlim := tendsto_of_pre hy
  have hCb : IsClosed (insert (.br b) C) := hlim.isCompact_insert_range.isClosed
  have hC : IsClosed C := by
    refine hq.isClosed_preimage.mp (isClosed_of_closure_subset fun z hz ↦ ?_)
    have hz' : g z ∈ insert (.br b) C :=
      closure_minimal (preimage_mono (subset_insert _ _)) (hCb.preimage hq.continuous) hz
    rcases hz' with hz' | hz'
    · exfalso
      obtain ⟨a, ha⟩ := iUnion_eq_univ_iff.mp hvc z
      have hact : Active g v b a := ⟨z, ha, hz', closure_mono (preimage_mono (by
        rintro _ ⟨j, rfl⟩
        exact ⟨y j, rfl⟩)) hz⟩
      obtain ⟨w, hwa, j, hj⟩ := mem_closure_iff.mp hz _ (hvo a) ha
      exact hya j a hact ⟨w, hwa, hj.symm⟩
    · exact hz'
  obtain ⟨j, hj⟩ := hC.mem_of_tendsto hlim (Eventually.of_forall fun j ↦ mem_range_self j)
  cases hj

/-- The space is not a quotient `s`-image of a locally separable metric space if for each countable
partition of the branches some node of length `l` has uncountably many immediate successors on
branches in the first `l` parts. -/
theorem not_quotient (ht : ∀ ν : I → ℕ, ∃ l d₀, ¬ {a | ∃ d, ν d ≤ l ∧ (∀ j < l, t d j = t d₀ j) ∧
    t d l = a}.Countable) (hN : IsLocallySeparable N) (hg : IsQuotientSMap g) : False := by
  obtain ⟨hq, hs⟩ := hg
  choose U hU hxU hsep using hN
  obtain ⟨v, hvo, hvc, hvf, hvU⟩ := precise_refinement U hU
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hxU x⟩)
  have hvs (a : N) : IsSeparable (v a) :=
    have := hsep a
    (IsSeparable.of_subtype (U a)).mono (hvU a)
  have hLc (x : Pt t) : {a | x ∈ g '' v a}.Countable := by
    have := hs x
    obtain ⟨c, hcs, hc, hd⟩ := (IsSeparable.of_subtype (g ⁻¹' {x})).exists_countable_dense_subset
    refine (hc.biUnion fun z _ ↦ (hvf.point_finite z).countable).mono ?_
    rintro a ⟨z, hz, hzx⟩
    obtain ⟨w, hwv, hwc⟩ := mem_closure_iff.mp (hd (show z ∈ g ⁻¹' {x} from hzx)) _ (hvo a) hz
    exact mem_biUnion hwc hwv
  choose n hn using exists_level hq hvo hvc
  obtain ⟨l, d₀, hΞ⟩ := ht fun d ↦ n ⟨branch t d, d, rfl⟩
  let s : Node t := ⟨fun n ↦ if n < l then branch t d₀ n else fun _ ↦ false, d₀, l, rfl⟩
  let Ξ := {a | ∃ d, n ⟨branch t d, d, rfl⟩ ≤ l ∧ (∀ j < l, t d j = t d₀ j) ∧ t d l = a}
  have hex (a : Ξ) : ∃ b : Branch t, n b ≤ l ∧ Pre b l s ∧ ∀ j, b.val l (j + 1) = a.val j := by
    obtain ⟨a, d, hd, hdl, rfl⟩ := a
    refine ⟨⟨branch t d, d, rfl⟩, hd, fun i hi ↦ ?_, fun j ↦ rfl⟩
    change (if i < l then branch t d₀ i else fun _ ↦ false) = branch t d i
    rw [ite_eq_left hi]
    funext j
    cases j with
    | zero => rfl
    | succ j => exact (congrFun (hdl i hi) j).symm
  choose d hdl hds hda using hex
  have hact (a : Ξ) : ∃ e, Active g v (d a) e ∧ Pt.node s ∈ g '' v e :=
    hn (d a) s ((hds a).mono (hdl a))
  choose e he hes using hact
  -- uncountably many successors with the same piece
  obtain ⟨e₀, he₀⟩ : ∃ e₀, ¬ (e ⁻¹' {e₀}).Countable := by
    by_contra! hall
    refine hΞ (countable_coe_iff.mp (countable_univ_iff.mp
      (((hLc (.node s)).biUnion fun x _ ↦ hall x).mono ?_)))
    exact fun a _ ↦ mem_biUnion (hes a) rfl
  choose z hzv hzb hzc using he
  -- neighbourhoods in the piece
  have hO (a : Ξ) : ∃ O : Set N, IsOpen O ∧ z a ∈ O ∧
      ∀ w ∈ O, ∀ y, g w = .node y → Pre (d a) (l + 1) y := by
    by_contra! hno
    have hball (k : ℕ) := hno (Metric.ball (z a) (1 / (k + 1))) Metric.isOpen_ball
      (Metric.mem_ball_self Nat.one_div_pos_of_nat)
    choose w hw y hwy hy using hball
    have hwz : Tendsto w atTop (𝓝 (z a)) := by
      rw [tendsto_iff_dist_tendsto_zero]
      exact squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ (Metric.mem_ball.mp (hw k)).le)
        tendsto_one_div_add_atTop_nhds_zero_nat
    have h1 := (hq.continuous.tendsto (z a)).comp hwz
    rw [hzb a] at h1
    have h2 : (fun k ↦ Pt.node (y k)) = g ∘ w := funext fun k ↦ (hwy k).symm
    rw [← h2] at h1
    obtain ⟨k, hk⟩ := (eventually_pre h1 (l + 1)).exists
    exact hy k hk
  choose O hOo hzO hOy using hO
  have : SeparableSpace (v e₀) := (hvs e₀).separableSpace
  have : SecondCountableTopology (v e₀) := UniformSpace.secondCountable_of_separable _
  have hbas (a : e ⁻¹' {e₀}) : ∃ B ∈ countableBasis (v e₀),
      ∃ h : z a ∈ v e₀, (⟨z a, h⟩ : v e₀) ∈ B ∧ B ⊆ Subtype.val ⁻¹' O a := by
    have h : z a ∈ v e₀ := by
      have := hzv a
      rwa [show e a = e₀ from a.property] at this
    obtain ⟨B, hB, h1, h2⟩ := (isBasis_countableBasis (v e₀)).exists_subset_of_mem_open
      (show (⟨z a, h⟩ : v e₀) ∈ Subtype.val ⁻¹' O a from hzO a)
      ((hOo a).preimage continuous_subtypeVal)
    exact ⟨B, hB, h, h1, h2⟩
  choose B hB hzv' hzB hBO using hbas
  have hninj : ¬ Function.Injective B := fun hinj ↦ he₀ (by
    have hc := (countable_countableBasis (v e₀)).to_subtype
    have : Function.Injective fun a ↦ (⟨B a, hB a⟩ : countableBasis (v e₀)) :=
      fun a a' h ↦ hinj (congrArg Subtype.val h)
    exact countable_coe_iff.mp this.countable)
  obtain ⟨a, a', haa, hne⟩ := Function.not_injective_iff.mp hninj
  obtain ⟨W, hW, hWB⟩ := isOpen_induced_iff.mp ((isBasis_countableBasis _).isOpen (hB a))
  have hzW : z a ∈ W ∩ v e₀ := by
    have := hzB a
    rw [← hWB] at this
    exact ⟨this, hzv' a⟩
  obtain ⟨w, ⟨hwW, hwv⟩, y, hy⟩ := mem_closure_iff.mp (hzc a) _ (hW.inter (hvo e₀)) hzW
  have hwB : (⟨w, hwv⟩ : v e₀) ∈ B a := by
    rw [← hWB]
    exact hwW
  have h1 := hOy a w (hBO a hwB) y hy.symm l (Nat.lt_succ_self l)
  have h2 := hOy a' w (hBO a' (haa ▸ hwB)) y hy.symm l (Nat.lt_succ_self l)
  refine hne (Subtype.ext (Subtype.ext (funext fun j ↦ ?_)))
  rw [← hda, ← hda, ← h1, ← h2]

end

end TopologyByExample.OpenProblems.Resolved.BranchSpace
