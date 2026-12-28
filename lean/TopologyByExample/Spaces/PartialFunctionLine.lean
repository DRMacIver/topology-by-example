/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayeredTopology
public import TopologyByExample.Operators.WidelyConnectedRefinements
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# The real line with finite partial functions as labels

At a new coordinate record the point itself. Two points using the
same coordinate for this purpose have disjoint basic neighbourhoods.
Labels at fresh coordinates ensure that no clopen partition of the
line is introduced.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.PartialLine

/-- A finite collection of coordinate assignments. -/
abbrev Assignments := Finset (ℕ × ℝ)

/-- At most one value for each coordinate. -/
def Valid (F : Assignments) : Prop :=
  ∀ i x y, (i, x) ∈ F → (i, y) ∈ F → x = y

/-- A coordinate above every one already in the list. -/
def fresh (F : Assignments) := F.sup Prod.fst + 1

theorem lt_fresh {F : Assignments} {i : ℕ} {x : ℝ} (h : (i, x) ∈ F) : i < fresh F :=
  Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) h)

/-- Reindex finite sets of reals by finite sets of assignments. -/
def coding : Finset ℝ ≃ Assignments :=
  (Cardinal.eq.mp (show #(Finset ℝ) = #Assignments by
    rw [show Assignments = Finset (ℕ × ℝ) from rfl, mk_finset_of_infinite,
      mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_mk_eq])).some

/-- The initial assignments have dense fibres in the ordinary line. -/
def raw (x : ℝ) := coding ((exists_dense_labelling ℝ).choose x)

/-- Discard inconsistent assignments before recording the point itself. -/
def extra (x : ℝ) : Assignments :=
  open Classical in if Valid (raw x) then raw x else ∅

/-- The coordinate recording the point itself. -/
def coord (x : ℝ) := fresh (extra x)

/-- Every label includes its own centre as a value. -/
def label (x : ℝ) := insert (coord x, x) (extra x)

/-- The line with open tests for the values of the partial function. -/
abbrev Space := Layered label

instance : Nontrivial Space :=
  ⟨⟨0⟩, ⟨1⟩, fun h ↦ zero_ne_one (congrArg Layered.base h)⟩

theorem valid (x : ℝ) : Valid (label x) := by
  have hv : Valid (extra x) := by
    unfold extra
    split
    · assumption
    exact fun _ _ _ h ↦ (Finset.notMem_empty _ h).elim
  intro i y z hy hz
  rcases Finset.mem_insert.mp hy with h | hy
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rcases Finset.mem_insert.mp hz with h | hz
    · exact (Prod.mk.inj h).2.symm
    exact (lt_irrefl _ (lt_fresh hz)).elim
  rcases Finset.mem_insert.mp hz with h | hz
  · exact ((lt_fresh hy).ne (Prod.mk.inj h).1).elim
  exact hv _ _ _ hy hz

private theorem raw_hit {V : Set ℝ} (ho : IsOpen V) (hn : V.Nonempty) (F : Assignments) :
    ∃ x ∈ V, raw x = F := by
  obtain ⟨x, hx, he⟩ := ((exists_dense_labelling ℝ).choose_spec
    (coding.symm F)).inter_open_nonempty V ho hn
  exact ⟨x, hx, coding.eq_symm_apply.mp he⟩

private theorem hit {V : Set ℝ} (ho : IsOpen V) (hn : V.Nonempty) {F : Assignments}
    (hf : Valid F) : ∃ x ∈ V, F ⊆ label x := by
  obtain ⟨x, hx, he⟩ := raw_hit ho hn F
  have h : extra x = F := by simp [extra, he, hf]
  exact ⟨x, hx, h ▸ Finset.subset_insert (coord x, x) (extra x)⟩

/-- In every ordinary open set there are points avoiding any initial block of coordinates. -/
private theorem new_coords {V : Set ℝ} (ho : IsOpen V) (hn : V.Nonempty) (n : ℕ) :
    ∃ x ∈ V, ∀ i y, (i, y) ∈ label x → n ≤ i := by
  obtain ⟨x, hx, he⟩ := raw_hit ho hn {(n, 0)}
  have hv : Valid {(n, 0)} := by
    intro i y z hy hz
    exact (Prod.mk.inj ((Finset.mem_singleton.mp hy).trans (Finset.mem_singleton.mp hz).symm)).2
  have ha : extra x = {(n, 0)} := by simp [extra, he, hv]
  refine ⟨x, hx, fun i y hy ↦ ?_⟩
  rcases Finset.mem_insert.mp hy with h | hy
  · rw [(Prod.mk.inj h).1]
    exact (lt_fresh (show (n, (0 : ℝ)) ∈ extra x by simp [ha])).le
  rw [ha] at hy
  exact (Prod.mk.inj (Finset.mem_singleton.mp hy)).1.symm.le

private theorem compatible {x y : ℝ} {n : ℕ} (hx : fresh (label x) ≤ n)
    (hy : ∀ i t, (i, t) ∈ label y → n ≤ i) : Valid (label x ∪ label y) := by
  intro i a b ha hb
  rcases Finset.mem_union.mp ha with ha | ha <;> rcases Finset.mem_union.mp hb with hb | hb
  · exact valid x i a b ha hb
  · exact ((lt_fresh ha).not_ge (hx.trans (hy _ _ hb))).elim
  · exact ((lt_fresh hb).not_ge (hx.trans (hy _ _ ha))).elim
  exact valid y i a b ha hb

private theorem mem_closure {V : Set ℝ} (ho : IsOpen V) {A : Set Space} {x : ℝ}
    (hs : ∀ z : Space, z.base ∈ V → label x ⊆ label z.base → z ∈ A)
    {y : ℝ} (hy : y ∈ V) (hc : Valid (label x ∪ label y)) :
    Layered.mk y ∈ closure A := by
  refine Layered.mem_closure_iff'.mpr fun W hw hyw ↦ ?_
  obtain ⟨z, ⟨hz, hzw⟩, hf⟩ := hit (ho.inter hw) ⟨y, hy, hyw⟩ hc
  exact ⟨⟨z⟩, hs _ hz (Finset.union_subset_iff.mp hf).1, hzw, (Finset.union_subset_iff.mp hf).2⟩

private theorem ordinary_open {A : Set Space} (ha : IsClopen A) :
    IsOpen (Layered.mk ⁻¹' A) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hxv, hs⟩ := Layered.isOpen_iff.mp ha.isOpen ⟨x⟩ hx
  refine ⟨V, fun y hy ↦ ?_, hv, hxv⟩
  by_contra hn
  obtain ⟨W, hw, hyw, ht⟩ := Layered.isOpen_iff.mp ha.isClosed.isOpen_compl ⟨y⟩ hn
  obtain ⟨z, ⟨hz, hzw⟩, hnz⟩ := new_coords (hv.inter hw) ⟨y, hy, hyw⟩
    (max (fresh (label x)) (fresh (label y)))
  have h₁ := mem_closure (x := x) hv hs hz (compatible (le_max_left _ _) hnz)
  have h₂ := mem_closure (x := y) hw ht hzw (compatible (le_max_right _ _) hnz)
  exact (ha.isOpen.isClosed_compl.closure_eq.subset h₂) (ha.isClosed.closure_eq.subset h₁)

theorem preconnectedSpace : PreconnectedSpace Space := by
  refine preconnectedSpace_iff_clopen.mpr fun s hs ↦ ?_
  have hc : IsClopen (Layered.mk ⁻¹' s) :=
    ⟨isOpen_compl_iff.mp (ordinary_open hs.compl), ordinary_open hs⟩
  have hsurj := (Layered.equiv label).symm.surjective
  exact (isClopen_iff.mp hc).imp
    (fun h ↦ hsurj.preimage_injective (h.trans preimage_empty.symm))
    fun h ↦ hsurj.preimage_injective (h.trans preimage_univ.symm)

theorem cutPointSpace : CutPointSpace Space := by
  let := preconnectedSpace
  exact cutPointSpace_of_continuous_equiv_real (Layered.equiv label) Layered.continuous_base

theorem compression : SeparableCompression Space :=
  .of_injection Layered.continuous_base Layered.base_injective

/-- Sort the basic neighbourhoods by their radius and their distinguished coordinate. -/
theorem sigmaDisjoint : HasSigmaDisjointBase Space := by
  let V (x : Space) (k : ℕ) :=
    {y : Space | y.base ∈ Metric.ball x.base (1 / (k + 1 : ℝ)) ∧ label x.base ⊆ label y.base}
  let B (n : ℕ) := (fun x ↦ V x (Nat.unpair n).2) ''
    {x : Space | coord x.base = (Nat.unpair n).1}
  refine ⟨B, ?_, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · rintro n _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hn
    refine disjoint_left.mpr fun z hz hz' ↦ hn ?_
    have he : coord x.base = coord y.base :=
      (show coord x.base = (Nat.unpair n).1 from hx).trans (Eq.symm hy)
    have h : x.base = y.base := valid z.base (coord x.base) _ _
      (hz.2 (Finset.mem_insert_self _ _)) (hz'.2 (by rw [he]; exact Finset.mem_insert_self _ _))
    rw [Layered.base_injective h]
  · intro U hu
    obtain ⟨n, x, -, rfl⟩ := mem_iUnion.mp hu
    exact Layered.isOpen_above Metric.isOpen_ball _
  · intro x U hx hu
    obtain ⟨W, hw, hxw, hs⟩ := Layered.isOpen_iff.mp hu x hx
    obtain ⟨r, hr, ht⟩ := Metric.mem_nhds_iff.mp (hw.mem_nhds hxw)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
    refine ⟨V x k, mem_iUnion.mpr ⟨Nat.pair (coord x.base) k, ?_⟩,
      ⟨Metric.mem_ball_self (by positivity), Finset.Subset.refl _⟩,
      fun y hy ↦ hs y (ht (Metric.ball_subset_ball hk.le hy.1)) hy.2⟩
    exact ⟨x, by simp, by simp⟩

/-- A lower bound on the gap to the remaining values makes a closed discrete layer. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  let L (x : Space) := (label x.base).image Prod.snd
  let D (n : ℕ) := {x : Space | ∀ y ∈ L x, dist x.base y < 1 / (n + 1 : ℝ) → y = x.base}
  refine ⟨D, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · let S := (L x : Set ℝ) \ {x.base}
    have hc : IsClosed S := (L x).finite_toSet.sdiff.isClosed
    obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (hc.isOpen_compl.mem_nhds
      (show x.base ∈ Sᶜ from fun h ↦ h.2 rfl))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine mem_iUnion.mpr ⟨n, fun y hy h ↦ ?_⟩
    by_contra he
    exact hs (Metric.mem_ball.mpr ((dist_comm _ _).trans_lt (h.trans hn))) ⟨hy, he⟩
  · refine isClosed_and_discrete_iff.mpr fun z ↦ disjoint_principal_right.mpr ?_
    have hp : 0 < 1 / (n + 1 : ℝ) := by positivity
    refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
      ⟨_, (Layered.isOpen_above (ℓ := label) Metric.isOpen_ball (label z.base)).mem_nhds
        ⟨Metric.mem_ball_self hp, le_rfl⟩, ?_⟩
    rintro y ⟨hy, hz⟩ hd
    have hm : z.base ∈ L y := Finset.mem_image.mpr
      ⟨(coord z.base, z.base), hy.2 (Finset.mem_insert_self _ _), rfl⟩
    exact hz (Layered.base_injective (hd z.base hm (Metric.mem_ball.mp hy.1)).symm)

/-- Select countably many ordinary domains for each initial block to avoid. -/
theorem weaklyLindelof : WeaklyLindelofSpace Space := by
  refine ⟨fun C ho he ↦ ?_⟩
  choose U hu hx using fun x : Space ↦ mem_sUnion.mp (he.symm.subset (mem_univ x))
  choose V hv hy hs using fun x ↦ Layered.isOpen_iff.mp (ho _ (hu x)) x (hx x)
  let S (n : ℕ) := {x : Space | ∀ i y, (i, y) ∈ label x.base → n ≤ i}
  have choose_sets (n : ℕ) : ∃ T : Set (S n), T.Countable ∧
      (⋃ x ∈ T, V x.val) = ⋃ x : S n, V x.val :=
    eq_open_union_countable (fun x : S n ↦ V x.val) fun x ↦ hv x.val
  choose T ht hcov using choose_sets
  let D := ⋃ n, (fun x : S n ↦ U x.val) '' T n
  refine ⟨D, iUnion_subset fun n ↦ image_subset_iff.mpr (fun x _ ↦ hu _),
    countable_iUnion fun n ↦ (ht n).image _, dense_iff_inter_open.mpr ?_⟩
  intro A ha hn
  obtain ⟨x, hxa⟩ := hn
  obtain ⟨W, hw, hxw, hwa⟩ := Layered.isOpen_iff.mp ha x hxa
  let n := fresh (label x.base)
  obtain ⟨z, hz, hnew⟩ := new_coords hw ⟨x.base, hxw⟩ n
  obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.mp ((hcov n).symm.subset
    (mem_iUnion.mpr ⟨⟨⟨z⟩, hnew⟩, hy _⟩))
  obtain ⟨t, ⟨htw, htv⟩, hl⟩ := hit (hw.inter (hv y.val)) ⟨z, hz, hzy⟩
    (compatible (x := x.base) (y := y.val.base) le_rfl y.property)
  exact ⟨⟨t⟩, hwa _ htw (Finset.union_subset_iff.mp hl).1,
    mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨n, y, hyt, rfl⟩,
      hs y.val _ htv (Finset.union_subset_iff.mp hl).2⟩⟩

end TopologyByExample.PartialLine
