/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalGridFamilies
public import Mathlib.Data.Finset.SymmDiff

/-!
# The stages of the ordinal rows with labelled blocks

Each countable ordinal indexes a row of finite subsets of the integers.
We use an auxiliary graph with an ordinal coordinate and two Cantor
coordinates. A stage in the graph controls a family of closed blocks.
Accumulation of distinct sites forces infinitely many shells at a stage
to have infinite traces. Each stage can also name nodes up to and
including the next row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped symmDiff

namespace TopologyByExample.Alpha.NoethTower

/-- The points before adding the endpoint. -/
abbrev Node := OmegaOne × Finset ℕ

/-- Two Cantor coordinates. -/
abbrev Palette := OrdinalGrid.Label × OrdinalGrid.Label

/-- The ambient space in which the stages will be indexed. -/
abbrev Stage := OmegaOne × Palette

/-- The two Cantor coordinates together determine the point. -/
def paint (x : Node) : Palette := (OrdinalGrid.label x.1, fun n ↦ decide (n ∈ x.2))

theorem paint_inj : Injective paint := by
  rintro ⟨a, s⟩ ⟨b, t⟩ h
  obtain ⟨ha, hs⟩ := Prod.mk.inj h
  refine Prod.ext (OrdinalGrid.label.injective ha) (Finset.ext fun n ↦ ?_)
  simpa using congrArg (fun f : ℕ → Bool ↦ f n) hs

/-- The graph of the colouring and the ordinal coordinate. -/
def site (x : Node) : Stage := (x.1, paint x)

theorem site_inj : Injective site := fun _ _ h ↦ paint_inj (congrArg Prod.snd h)

/-- A row of nodes. -/
def row (a : OmegaOne) : Set Node := {x | x.1 = a}

/-- Nodes up to and including a given row. -/
def segment (a : OmegaOne) : Set Node := {x | x.1 ≤ a}

theorem segment_countable (a : OmegaOne) : (segment a).Countable :=
  by
    have hc : (Iic a ×ˢ (univ : Set (Finset ℕ))).Countable :=
      (OmegaOne.countable_Iic a).prod (to_countable _)
    refine hc.mono ?_
    intro x hx
    exact mem_prod.mpr ⟨hx, mem_univ _⟩

theorem segment_nhds (p : Stage) : Prod.fst ⁻¹' Iic p.1 ∈ 𝓝 p :=
  by
    apply ((OmegaOne.isOpen_Iic p.1).preimage continuous_fst).mem_nhds
    exact mem_Iic.mpr (le_refl p.1)

/-- Accumulation witnessed by infinitely many points in every neighbourhood. -/
def Thick {Y : Type} (f : Y → Stage) (S : Set Y) (p : Stage) : Prop :=
  ∀ U ∈ 𝓝 p, (S ∩ f ⁻¹' U).Infinite

theorem thick_of_limit {Y : Type} {f : Y → Stage} {S : Set Y} {p : Stage}
    {u : ℕ → Y} (hi : Injective u) (hs : ∀ n, u n ∈ S)
    (ht : Tendsto (f ∘ u) atTop (𝓝 p)) : Thick f S p := by
  intro U hu hf
  have hf' := hf.preimage hi.injOn
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually hu)
  exact (Ici_infinite n) (hf'.subset fun k hk ↦ ⟨hs k, hn k hk⟩)

/-- Any infinite set of nodes or stages has a point of accumulation. -/
theorem thick_exists {Y : Type} (f : Y → Stage) {S : Set Y} (h : S.Infinite) :
    ∃ p, Thick f S p := by
  let e := h.natEmbedding _
  let u := Subtype.val ∘ e
  have hi : Injective u := Subtype.val_injective.comp e.injective
  let v := Prod.fst ∘ f ∘ u
  obtain ⟨a, -, r, hr, ht⟩ := (OmegaOne.omegaBounded _ (countable_range v)).isSeqCompact
    (x := v) fun n ↦ subset_closure (mem_range_self n)
  obtain ⟨b, c, hc, hb⟩ := SeqCompactSpace.tendsto_subseq (Prod.snd ∘ f ∘ u ∘ r)
  exact ⟨(a, b), thick_of_limit (f := f) (u := u ∘ r ∘ c)
    (hi.comp (hr.injective.comp hc.injective)) (fun n ↦ (e (r (c n))).property)
    ((ht.comp hc.tendsto_atTop).prodMk_nhds hb)⟩

/-- Each row has no isolated points on the graph. -/
theorem thick_row {S : Set Node} {a : OmegaOne} (hs : row a ⊆ S) (t : Finset ℕ) :
    Thick site S (site (a, t)) := by
  let u (n : ℕ) : Node := (a, {n} ∆ t)
  have hi : Injective u := by
    intro n m h
    exact Finset.singleton_injective (symmDiff_left_inj.mp (Prod.mk.inj h).2)
  refine thick_of_limit hi (fun _ ↦ hs rfl) (tendsto_const_nhds.prodMk_nhds
    (tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.mpr fun i ↦ ?_)))
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [u, Finset.mem_symmDiff, hn.ne]

/-- Decreasing neighbourhoods at a stage. -/
def around (p : Stage) := (𝓝 p).exists_antitone_basis.choose

theorem basis (p : Stage) : (𝓝 p).HasAntitoneBasis (around p) :=
  (𝓝 p).exists_antitone_basis.choose_spec

open Classical in
/-- Use zero also at the centre, if it is a node. -/
def shell (p : Stage) (x : Node) : ℕ :=
  if h : ∃ n, site x ∉ around p n then Nat.find h else 0

theorem shell_le {p : Stage} {x : Node} {n : ℕ} (h : site x ∉ around p n) :
    shell p x ≤ n := by
  classical
  have he : ∃ i, site x ∉ around p i := ⟨n, h⟩
  rw [shell, dite_eq_left he]
  exact Nat.find_min' he h

theorem shell_gt {p : Stage} {x : Node} {n : ℕ} (hx : site x ≠ p)
    (h : site x ∈ around p n) : n < shell p x := by
  classical
  obtain ⟨m, hm⟩ := (basis p).mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show p ∈ ({site x} : Set Stage)ᶜ from Ne.symm hx))
  have he : ∃ i, site x ∉ around p i := ⟨m, fun h ↦ hm h rfl⟩
  rw [shell, dite_eq_left he]
  exact lt_of_not_ge fun hn ↦ Nat.find_spec he ((basis p).antitone hn h)

/-- The shell inside the initial segment at this stage. -/
def layer (p : Stage) (n : ℕ) : Set Node := {x ∈ segment p.1 | shell p x = n}

/-- An infinite collection of accumulating sites gives infinitely many
shells with infinite trace at a limit of the sites. -/
theorem rich_layers {T : Set Stage} {S : Set Node} {p : Stage}
    (ht : Thick id T p) (hs : ∀ q ∈ T, Thick site S q) :
    {n | (S ∩ layer p n).Infinite}.Infinite := by
  intro hf
  obtain ⟨m, hm⟩ := hf.bddAbove
  let A := interior (around p m ∩ Prod.fst ⁻¹' Iic p.1)
  have hA : A ∈ 𝓝 p := interior_mem_nhds.mpr (inter_mem ((basis p).mem m) (segment_nhds p))
  obtain ⟨q, ⟨hq, hqA⟩, hn⟩ := (ht A hA).exists_notMem_finite (finite_singleton p)
  obtain ⟨U, V, hu, hv, hqu, hpv, hd⟩ := t2_separation (show q ≠ p from hn)
  obtain ⟨k, hk⟩ := (basis p).mem_iff.mp (hv.mem_nhds hpv)
  have ht' := hs q hq (A ∩ U) (inter_mem (isOpen_interior.mem_nhds hqA) (hu.mem_nhds hqu))
  have hfin := (finite_Iic k).biUnion (t := fun n ↦ if m < n then S ∩ layer p n else ∅)
    (fun n _ ↦ by
      split_ifs with h
      · by_contra hinf
        exact (not_lt_of_ge (hm hinf)) h
      exact finite_empty)
  refine ht' (hfin.subset ?_)
  rintro x ⟨hx, hxA, hxu⟩
  have hxx : site x ∉ V := fun h ↦ disjoint_left.mp hd hxu h
  have hle := shell_le (x := x) (p := p) (n := k) fun h ↦ hxx (hk h)
  have hmem := interior_subset (show site x ∈ A from hxA)
  have hgt := shell_gt (x := x) (p := p) (n := m) (fun he ↦ hxx (he.symm ▸ hpv)) hmem.1
  exact mem_iUnion₂.mpr ⟨shell p x, hle, by rw [ite_eq_left hgt]; exact ⟨hx, hmem.2, rfl⟩⟩

/-- The compact ordinal interval will run through these nodes. -/
def anchor (a : OmegaOne) : Node := (a, ∅)

theorem anchor_inj : Injective anchor := fun _ _ h ↦ congrArg Prod.fst h

/-- A countable set of permitted points for each label. -/
def allowed (p : Stage) : Set Node :=
  segment (Order.succ p.1) ∪ paint ⁻¹' {p.2}

theorem allowed_countable (p : Stage) : (allowed p).Countable :=
  (segment_countable _).union ((countable_singleton p.2).preimage paint_inj)

theorem allowed_of_le {p : Stage} {x : Node} (h : x.1 ≤ p.1) : x ∈ allowed p :=
  .inl (h.trans (Order.le_succ _))

/-- A common permitted point remains permitted at a limit stage. -/
theorem allowed_limit {p : Stage} {T : Set Stage} {x : Node} (ht : Thick id T p)
    (h : ∀ q ∈ T, x ∈ allowed q) : x ∈ allowed p := by
  by_cases he : paint x = p.2
  · exact .inr he
  have hu : Prod.snd ⁻¹' ({paint x} : Set Palette)ᶜ ∈ 𝓝 p :=
    (isClosed_singleton.isOpen_compl.preimage continuous_snd).mem_nhds (Ne.symm he)
  obtain ⟨q, hq, hl, hn⟩ := (ht _ (inter_mem (segment_nhds p) hu)).nonempty
  rcases h q hq with hq' | hq'
  · exact .inl ((show x.1 ≤ Order.succ q.1 from hq').trans (Order.succ_mono hl))
  exact (hn (show paint x = q.2 from hq').symm).elim

/-- An injective assignment to the permitted points paired with bits. -/
def labels (p : Stage) :=
  (countable_iff_exists_injOn.mp
    ((allowed_countable p).prod (to_countable (univ : Set Bool)))).choose

/-- Two names for each permitted point, neither of them 2. -/
def name (p : Stage) (x : Node) (b : Bool) : ℕ := labels p (x, b) + 3

theorem name_ne (p : Stage) (x : Node) (b : Bool) : name p x b ≠ 2 := by
  unfold name
  omega

private theorem name_inj {p : Stage} {x y : Node} {b c : Bool}
    (hx : x ∈ allowed p) (hy : y ∈ allowed p) (h : name p x b = name p y c) :
    x = y ∧ b = c := by
  have hi : InjOn (labels p) (allowed p ×ˢ (univ : Set Bool)) :=
    (countable_iff_exists_injOn.mp
      ((allowed_countable p).prod (to_countable (univ : Set Bool)))).choose_spec
  exact Prod.mk.inj (hi (show (x, b) ∈ _ from ⟨hx, trivial⟩)
    (show (y, c) ∈ _ from ⟨hy, trivial⟩) (Nat.add_right_cancel h))

theorem names_differ {p : Stage} {x : Node} (hx : x ∈ allowed p) :
    name p x false ≠ name p x true := by
  intro he
  exact Bool.false_ne_true (name_inj hx hx he).2

open Classical in
/-- Decode the label, using the anchor for an unused number. -/
def named (p : Stage) (m : ℕ) : Node :=
  if h : ∃ x ∈ allowed p, ∃ b, name p x b = m then h.choose else anchor p.1

theorem named_mem (p : Stage) (m : ℕ) : named p m ∈ allowed p := by
  unfold named
  split_ifs with h
  · exact h.choose_spec.1
  exact allowed_of_le (le_refl p.1)

theorem named_name {p : Stage} {x : Node} (hx : x ∈ allowed p) (b : Bool) :
    named p (name p x b) = x := by
  have h : ∃ y ∈ allowed p, ∃ c, name p y c = name p x b := ⟨x, hx, b, rfl⟩
  rw [named, dite_eq_left h]
  obtain ⟨c, hc⟩ := h.choose_spec.2
  exact (name_inj h.choose_spec.1 hx hc).1

end TopologyByExample.Alpha.NoethTower
