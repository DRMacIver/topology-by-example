/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanPorts
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Spaces.KannanUltrafilters
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Countably many continuous self-maps and disconnected quasicomponents

A variant of the independent bit argument for Kannan ultrafilters gives
a countable family of hyperconnected spaces with only constant continuous
maps between different members. Attach two limits to a sequence of such
spaces using incompatible conditions on the traces of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.FewMapsLimits

open Kannan

/-! ## A simultaneous separation property for countably many ultrafilters

The induction below adapts the one in KannanUltrafilters. At each step
impose the opposite setting of the bit on *all* other filters.
-/

private def Separate (q : Task) (f : ℕ → Filter D) : Prop :=
  ∃ B : Set D, (∀ k ≠ q.1, B ∈ f k) ∧ (q.2.2 ⁻¹' B)ᶜ ∈ f q.1

private theorem advance {S : Set Bit} (f : ℕ → Filter D) (h : ∀ i, Reserve (f i) S) (hs : #S < 𝔠)
    (q : Task) : ∃ v : Stage, v.base ≤ f ∧ Separate q v.base ∧
      ∀ i, Reserve (v.base i) (S ∪ ↑v.spent) := by
  classical
  obtain ⟨i, _, g⟩ := q
  obtain ⟨r, hr⟩ : ∃ r : Bit, r ∉ S := by
    by_contra! he
    rw [eq_univ_of_forall he, mk_univ, Bit, mk_set, mk_nat] at hs
    exact lt_irrefl _ hs
  obtain ⟨t, ht⟩ := (h i).decide (g ⁻¹' {d | read r d})
  obtain ⟨B, hb, ha⟩ : ∃ B : Set D, (∀ k, Reserve (f k ⊓ 𝓟 B) (insert r S)) ∧
      Reserve (f i ⊓ 𝓟 (g ⁻¹' B)ᶜ) (S ∪ ↑t) := by
    rcases ht with ht | ht
    · exact ⟨{d | ¬read r d}, fun k ↦ by simpa using (h k).force hr False,
        by simpa [preimage, compl_ofPred] using ht⟩
    · exact ⟨{d | read r d}, fun k ↦ by simpa using (h k).force hr True, ht⟩
  let u k := if k = i then f k ⊓ 𝓟 (g ⁻¹' B)ᶜ else f k ⊓ 𝓟 B
  refine ⟨⟨u, insert r t⟩, ?_, ⟨B, ?_, ?_⟩, ?_⟩
  · intro k
    change u k ≤ f k
    unfold u
    split <;> exact inf_le_left
  · intro k hk
    change B ∈ u k
    rw [show u k = _ from ite_eq_right hk]
    exact mem_inf_of_right (mem_principal_self _)
  · change _ ∈ u i
    simp only [u, ite_true]
    exact mem_inf_of_right (mem_principal_self _)
  · intro k
    change Reserve (u k) (S ∪ ↑(insert r t : Finset Bit))
    rw [Finset.coe_insert]
    by_cases hk : k = i
    · subst k
      simp only [u, ite_true]
      exact ha.weaken (by grind)
    simp only [u, ite_eq_right hk]
    exact (hb k).weaken (by grind)

private def used {ι : Type} (v : ι → Stage) : Set Bit :=
  ⋃ i, ((v i).spent : Set Bit)

private def limit {ι : Type} (v : ι → Stage) (n : ℕ) : Filter D :=
  rows ⊓ ⨅ i, (v i).base n

private theorem limit_le {ι : Type} (v : ι → Stage) (i : ι) : limit v ≤ (v i).base :=
  fun _ ↦ inf_le_of_right_le (iInf_le _ i)

private theorem limit_reserve {ι : Type} [LinearOrder ι] (v : ι → Stage)
    (hm : Antitone fun i ↦ (v i).base)
    (hl : ∀ i n, (v i).base n ≤ rows)
    (hr : ∀ i n, Reserve ((v i).base n) (used v)) (n : ℕ) :
    Reserve (limit v n) (used v) := by
  rcases isEmpty_or_nonempty ι with he | he
  · simpa [limit] using rows_reserve.weaken (empty_subset (used v))
  intro t ht b U hu
  have hd : Directed (· ≥ ·) (fun i ↦ (v i).base n) := fun i j ↦
    ⟨max i j, hm (le_max_left _ _) n, hm (le_max_right _ _) n⟩
  obtain ⟨A, ha, B, hb, rfl⟩ := mem_inf_iff.mp hu
  obtain ⟨i, hi⟩ := (mem_iInf_of_directed hd B).mp hb
  exact hr i n t ht b _ (inter_mem ((hl i n) ha) hi)

private theorem small_used {ι : Type} (v : ι → Stage) (h : #ι < 𝔠) : #(used v) < 𝔠 := by
  apply (mk_iUnion_le (fun i ↦ ((v i).spent : Set Bit))).trans_lt
  exact mul_lt_of_lt aleph0_le_continuum h
    ((ciSup_le' fun _ ↦ mk_le_aleph0).trans_lt aleph0_lt_continuum)

private theorem task_size : #Task = 𝔠 := by
  have hd : #D = ℵ₀ := mk_eq_aleph0 _
  simp only [Kannan.Task, mk_prod, mk_arrow, lift_id, hd, mk_nat, aleph0_power_aleph0,
    mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero]

private def Good (q : Task) {ι : Type} (v : ι → Stage) (w : Stage) : Prop :=
  w.base ≤ limit v ∧ Separate q w.base ∧ ∀ n, Reserve (w.base n) (used v ∪ ↑w.spent)

private noncomputable def nextStage (q : Task) {ι : Type} (v : ι → Stage) : Stage :=
  have : Nonempty Stage := ⟨⟨fun _ ↦ rows, ∅⟩⟩
  Classical.epsilon (Good q v)

variable {α : Type} [LinearOrder α] [WellFoundedLT α] (e : α ≃ Task)

private noncomputable def stages : α → Stage :=
  wellFounded_lt.fix fun (q : α) (g : ∀ r, r < q → Stage) ↦
    nextStage (e q) (fun i : Iio q ↦ g i i.property)

private theorem good_stages (he : (#α).ord = Ordinal.type (α := α) (· < ·))
    (q : α) : Good (e q) (fun r : Iio q ↦ stages e r) (stages e q) := by
  induction q using WellFoundedLT.induction with
  | ind q ih =>
    let v := fun i : Iio q ↦ stages e i
    have hm : Antitone fun i ↦ (v i).base := by
      intro i j hij
      rcases hij.eq_or_lt with rfl | hl
      · exact le_rfl
      exact (ih j j.property).1.trans (limit_le (fun k : Iio (j : α) ↦ stages e k) ⟨i, hl⟩)
    have hr : ∀ n, Reserve (limit v n) (used v) := by
      apply limit_reserve v hm (fun i n ↦ ((ih i i.property).1 n).trans inf_le_left)
      intro i n
      apply ((ih i i.property).2.2 n).weaken
      intro r h
      rcases h with h | h
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        exact mem_iUnion.mpr ⟨⟨j, lt_trans (mem_Iio.mp j.property) (mem_Iio.mp i.property)⟩, hj⟩
      exact mem_iUnion.mpr ⟨i, h⟩
    have hs := small_used v ((mk_Iio_lt q he).trans_eq ((mk_congr e).trans task_size))
    have eq : stages e q = nextStage (e q) v := by
      rw [stages, WellFounded.fix_eq]
      rfl
    rw [eq]
    exact Classical.epsilon_spec (show ∃ w, Good (e q) v w from advance (limit v) hr hs (e q))

include e in
private theorem final_base (he : (#α).ord = Ordinal.type (α := α) (· < ·)) :
    ∃ f : ℕ → Filter D, (∀ n, f n ≤ rows) ∧ (∀ n, (f n).NeBot) ∧ ∀ q, Separate q f := by
  have hg := good_stages e he
  have hm : Antitone fun i ↦ (stages e i).base := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact le_rfl
    exact (hg j).1.trans (limit_le (fun k : Iio j ↦ stages e k) ⟨i, h⟩)
  have hr : ∀ n, Reserve (limit (stages e) n) (used (stages e)) := by
    apply limit_reserve _ hm (fun i n ↦ ((hg i).1 n).trans inf_le_left)
    intro i n
    apply ((hg i).2.2 n).weaken
    intro r h
    rcases h with h | h
    · obtain ⟨j, hj⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨j, hj⟩
    exact mem_iUnion.mpr ⟨i, h⟩
  refine ⟨limit (stages e), fun _ ↦ inf_le_left, ?_, ?_⟩
  · intro n
    rw [Filter.neBot_iff]
    intro h
    obtain ⟨_, hd, _⟩ := hr n ∅ (by simp) (fun _ ↦ False) ∅ (by rw [h]; simp)
    exact hd
  · intro q
    obtain ⟨i, rfl⟩ := e.surjective q
    obtain ⟨B, hb, ha⟩ := (hg i).2.1
    exact ⟨B, fun k hk ↦ limit_le (stages e) i _ (hb k hk), limit_le (stages e) i _ ha⟩

/-- For each map out of a given ultrafilter there is a single test set
large for every other ultrafilter but small for the image. -/
theorem simultaneous :
    ∃ u : ℕ → Ultrafilter D, (∀ n, (u n : Filter D) ≤ rows) ∧
      ∀ i (g : D → D), ∃ B : Set D, (∀ j ≠ i, B ∈ u j) ∧ (g ⁻¹' B)ᶜ ∈ u i := by
  obtain ⟨l, hw, he⟩ := exists_ord_eq_type_lt Task
  obtain ⟨f, hf, hn, hm⟩ := @final_base Task l hw (Equiv.refl _) he
  refine ⟨fun n ↦ Ultrafilter.of (f n), fun n ↦ (Ultrafilter.of_le _).trans (hf n), ?_⟩
  intro i g
  obtain ⟨B, hb, ha⟩ := hm (i, 0, g)
  exact ⟨B, fun j hj ↦ Ultrafilter.of_le _ (hb j hj), Ultrafilter.of_le _ ha⟩

/-- Labels of the points in the family. -/
def label := reindex (ℕ × ℕ) ℕ

/-- A point can also be read as a parent and a letter. -/
def splitPoint := reindex ℕ (ℕ × D)

/-- The children at a given point. -/
def child (x : ℕ) (d : D) : ℕ := splitPoint.symm (x, d)

/-- Ultrafilter of the point x in block i. -/
def u (i x : ℕ) := simultaneous.choose (label (i, x))

private theorem child_inj (x : ℕ) : Function.Injective (child x) :=
  fun _ _ h ↦ (Prod.mk.inj (splitPoint.symm.injective h)).2

private theorem free (i x : ℕ) : (u i x : Filter D) ≤ cofinite := by
  intro A hA
  apply simultaneous.choose_spec.1
  apply mem_bind.mpr
  refine ⟨univ, univ_mem, fun n _ ↦ ?_⟩
  exact (show Function.Injective (fun z : Aux ↦ (n, (0 : Fin 3), z)) by
    intro a b he; simpa using he).tendsto_cofinite hA

private theorem avoid (i x : ℕ) (s : Set ℕ) (hs : s.Finite) :
    ∀ᶠ d in (u i x : Filter D), child x d ∉ s :=
  ((child_inj x).tendsto_cofinite.mono_left (free i x)).eventually hs.compl_mem_cofinite

/-! ## The blocks -/

/-- A set contains enough children of x in block i. -/
def Large (i : ℕ) (V : Set ℕ) (x : ℕ) : Prop :=
  ∀ᶠ d in (u i x : Filter D), child x d ∈ V

/-- Relative openness in the ith block. -/
structure BlockOpen (i : ℕ) (V : Set ℕ) : Prop where
  /-- All included points have many children in the set. -/
  inside : ∀ x ∈ V, Large i V x
  /-- The same holds at almost all points for nonempty opens. -/
  many : V.Nonempty → ∀ᶠ x in cofinite, Large i V x

variable {i j : ℕ} {U V : Set ℕ}

/-- Block opens are stable under intersections. -/
theorem BlockOpen.inter (hu : BlockOpen i U) (hv : BlockOpen i V) :
    BlockOpen i (U ∩ V) := by
  refine ⟨fun x hx ↦ (hu.inside x hx.1).and (hv.inside x hx.2), ?_⟩
  rintro ⟨x, hx, hx'⟩
  filter_upwards [hu.many ⟨x, hx⟩, hv.many ⟨x, hx'⟩] with y hy hy'
  exact hy.and hy'

private theorem singleton_compl (i x : ℕ) : BlockOpen i {x}ᶜ :=
  ⟨fun y _ ↦ avoid i y _ (finite_singleton x),
    fun _ ↦ Eventually.of_forall fun y ↦ avoid i y _ (finite_singleton x)⟩

private theorem meet (hu : BlockOpen i U) (hv : BlockOpen i V)
    (hu' : U.Nonempty) (hv' : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨x, h, h'⟩ := ((hu.many hu').and (hv.many hv')).exists
  obtain ⟨d, hd⟩ := (h.and h').exists
  exact ⟨_, hd⟩

private theorem point_test {f : ℕ → ℕ}
    (hf : ∀ V, BlockOpen j V → BlockOpen i (f ⁻¹' V))
    (x : ℕ) (h : (i, x) ≠ (j, f x)) :
    ∀ᶠ d in (u i x : Filter D), f (child x d) = f x := by
  let g (d : D) := (splitPoint (f (child x d))).2
  obtain ⟨B, hb, ha⟩ := simultaneous.choose_spec.2 (label (i, x)) g
  let V : Set ℕ := {y | y = f x ∨
    ((j, y) ≠ (i, x) ∧ (j, (splitPoint y).1) ≠ (i, x) ∧ (splitPoint y).2 ∈ B)}
  have hl (y : ℕ) (hy : (j, y) ≠ (i, x)) : Large j V y := by
    have h' : B ∈ (u j y : Filter D) := hb _ (fun he ↦ hy (label.injective he))
    filter_upwards [h', avoid j y _ (finite_singleton x)] with d hd hn
    refine .inr ⟨fun eq ↦ hn (congrArg Prod.snd eq), ?_⟩
    simpa only [child, Equiv.apply_symm_apply] using And.intro hy hd
  have hv : BlockOpen j V := by
    constructor
    · rintro y (rfl | h')
      · exact hl _ h.symm
      exact hl y h'.1
    intro _
    filter_upwards [(finite_singleton x).compl_mem_cofinite] with y hy
    exact hl y fun eq ↦ hy (congrArg Prod.snd eq)
  have ht := (hf V hv).inside x (.inl rfl)
  have ha' : (g ⁻¹' B)ᶜ ∈ (u i x : Filter D) := ha
  filter_upwards [ht, ha'] with d hd hn
  exact hd.resolve_right fun h' ↦ hn h'.2.2

/-- Every continuous map between blocks is constant unless it is the
identity on one block. -/
theorem classify_blocks {f : ℕ → ℕ}
    (hf : ∀ V, BlockOpen j V → BlockOpen i (f ⁻¹' V)) :
    (∃ t, ∀ x, f x = t) ∨ (i = j ∧ f = id) := by
  by_cases h : ∀ x, (i, x) = (j, f x)
  · exact .inr ⟨congrArg Prod.fst (h 0), funext fun x ↦ (congrArg Prod.snd (h x)).symm⟩
  push Not at h
  obtain ⟨x, hx⟩ := h
  refine .inl ⟨f x, ?_⟩
  intro z
  by_contra hz
  have he := (hf _ (singleton_compl j (f x))).many ⟨z, hz⟩
  obtain ⟨d, hd, hn, hl⟩ := ((point_test hf x hx).and
    ((avoid i x _ (finite_singleton (f x))).and
      (((child_inj x).tendsto_cofinite.mono_left (free i x)).eventually he))).exists
  have hm : (i, child x d) ≠ (j, f (child x d)) :=
    fun eq ↦ hn ((congrArg Prod.snd eq).trans hd)
  obtain ⟨a, ha, ha'⟩ := ((point_test hf _ hm).and hl).exists
  exact ha' (ha.trans hd)

/-! ## The two limiting points -/

/-- A distinguished block 0 with the first limit, the other blocks, and a second limit. -/
inductive Space
  | b (i : ℕ) (x : ℕ)
  | q


open Space

instance : Countable Space := by
  let f : Space → Option (ℕ × ℕ)
    | b i x => some (i, x)
    | q => none
  exact Function.Injective.countable (f := f) (by
    intro x y; cases x <;> cases y <;> simp [f])

/-- First limit. -/
def p : Space := b 0 0

instance : Nontrivial Space := ⟨q, p, by simp [p]⟩

/-- Membership of a neighbourhood at one of the two limits forces
eventual largeness at the corresponding point of each block. -/
def Tail (U : Set Space) (r : ℕ) : Prop :=
  ∀ᶠ n in atTop, Large (n+1) (b (n+1) ⁻¹' U) r

/-- Topology obtained by imposing the two additional neighbourhood conditions. -/
structure Open (U : Set Space) : Prop where
  /-- Each block has its prescribed relative topology. -/
  block : ∀ i, BlockOpen i (b i ⁻¹' U)
  /-- First limit uses point zero in each block. -/
  first : p ∈ U → Tail U 0
  /-- Second limit uses point one in each block. -/
  second : q ∈ U → Tail U 1

/-- Each tail condition is stable under intersection. -/
theorem Tail.inter {A B : Set Space} {r : ℕ} (h : Tail A r) (k : Tail B r) :
    Tail (A ∩ B) r :=
  (h.and k).mono fun _ e ↦ e.1.and e.2

/-- Each tail condition passes to supersets. -/
theorem Tail.mono {A B : Set Space} {r : ℕ} (h : Tail A r) (k : A ⊆ B) :
    Tail B r :=
  Filter.Eventually.mono h fun _ e ↦ e.mono fun _ he ↦ k he

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := by
    have hl (i x : ℕ) : Large i (b i ⁻¹' univ) x := Eventually.of_forall fun _ ↦ trivial
    exact ⟨fun i ↦ ⟨fun x _ ↦ hl i x, fun _ ↦ Eventually.of_forall (hl i)⟩,
      fun _ ↦ Eventually.of_forall fun _ ↦ hl _ _, fun _ ↦ Eventually.of_forall fun _ ↦ hl _ _⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun i ↦ (hu.block i).inter (hv.block i), fun h ↦ (hu.first h.1).inter (hv.first h.2),
      fun h ↦ (hu.second h.1).inter (hv.second h.2)⟩
  isOpen_sUnion S hs := by
    constructor
    · intro i
      constructor
      · rintro x ⟨A, ha, hx⟩
        exact ((hs _ ha).block i |>.inside x hx).mono fun _ he ↦ mem_sUnion_of_mem he ha
      rintro ⟨x, A, ha, hx⟩
      filter_upwards [((hs _ ha).block i).many ⟨x, hx⟩] with y hy
      exact hy.mono fun _ he ↦ mem_sUnion_of_mem he ha
    · rintro ⟨A, ha, hx⟩
      exact ((hs _ ha).first hx).mono (subset_sUnion_of_mem ha)
    rintro ⟨A, ha, hx⟩
    exact ((hs _ ha).second hx).mono (subset_sUnion_of_mem ha)

private theorem op {W : Set Space} : IsOpen W ↔ Open W := Iff.rfl

private theorem large_all (x : ℕ) (h : ∀ y, y ∈ U) : Large i U x :=
  Eventually.of_forall fun _ ↦ h _

private theorem opens_of_all (h : ∀ y, y ∈ U) : BlockOpen i U :=
  ⟨fun x _ ↦ large_all x h, fun _ ↦ Eventually.of_forall fun x ↦ large_all x h⟩

private theorem opens_of_none (h : ∀ y, y ∉ U) : BlockOpen i U :=
  ⟨fun x hx ↦ (h x hx).elim, fun ⟨x, hx⟩ ↦ (h x hx).elim⟩

private theorem restrict_open (h : BlockOpen i U) :
    IsOpen {z | ∀ x, z = b i x → x ∈ U} := by
  have ht (r : ℕ) : Tail {z | ∀ x, z = b i x → x ∈ U} r := by
    filter_upwards [eventually_gt_atTop i] with n hn
    exact large_all _ (by simp; omega)
  refine op.mpr ⟨fun j ↦ ?_, fun _ ↦ ht _, fun _ ↦ ht _⟩
  by_cases he : j = i
  · subst j; simpa using h
  exact opens_of_all (by simp [he])

private theorem clopen (n : ℕ) : IsClopen (range (b (n+1))) := by
  refine ⟨isOpen_compl_iff.mp ?_, op.mpr ⟨?_, by simp [p], by simp⟩⟩
  · have h := restrict_open (i := n+1) (U := ∅) (opens_of_none (by simp))
    rwa [show (range (b (n+1)))ᶜ = {z | ∀ x, z = b (n+1) x → x ∈ (∅ : Set ℕ)} by
      ext; simp [eq_comm]]
  intro i
  by_cases h : i = n+1
  · subst i; exact opens_of_all fun _ ↦ mem_range_self _
  exact opens_of_none (by simp [Ne.symm h])

private theorem complement_open {A : Set Space}
    (h : ∀ i x, Large i (b i ⁻¹' Aᶜ) x) : IsOpen Aᶜ :=
  op.mpr ⟨fun i ↦ ⟨fun x _ ↦ h i x, fun _ ↦ Eventually.of_forall (h i)⟩,
    fun _ ↦ Eventually.of_forall fun _ ↦ h _ _, fun _ ↦ Eventually.of_forall fun _ ↦ h _ _⟩

private theorem b_inj (i : ℕ) : Function.Injective (b i) := fun _ _ he ↦ (b.inj he).2

instance : T1Space Space := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  exact complement_open fun i x ↦
    avoid i x _ ((finite_singleton z).preimage (b_inj i).injOn)

/-- Infinite sets contain an infinite closed subset consisting of sparse traces. -/
theorem thin {A : Set Space} (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ IsClosed B := by
  by_cases h : ∀ i x, Large i (b i ⁻¹' Aᶜ) x
  · exact ⟨A, subset_rfl, ha, isOpen_compl_iff.mp (complement_open h)⟩
  push Not at h
  obtain ⟨i, x, hx⟩ := h
  let g := b i ∘ child x
  have hg := (b_inj i).comp (child_inj x)
  have hs : (g ⁻¹' A).Infinite := by
    intro hs
    exact hx (free i x hs.compl_mem_cofinite)
  let t := hs.natEmbedding _
  let w (n : ℕ) : D := (t n).val
  have hw : Function.Injective w := Subtype.val_injective.comp t.injective
  let C (r : ℕ) := range fun n ↦ w (2*n+r)
  have hd : Disjoint (C 0) (C 1) := by
    rintro S h0 h1 d h
    obtain ⟨m, e⟩ := h0 h
    obtain ⟨n, e'⟩ := h1 h
    have := hw (e.trans e'.symm)
    omega
  obtain ⟨r, hr⟩ : ∃ r, (C r)ᶜ ∈ (u i x : Filter D) := by
    by_cases he : C 0 ∈ (u i x : Filter D)
    · exact ⟨1, mem_of_superset he (disjoint_left.mp hd)⟩
    exact ⟨0, Ultrafilter.compl_mem_iff_notMem.mpr he⟩
  refine ⟨g '' C r, ?_, ?_, isOpen_compl_iff.mp (complement_open ?_)⟩
  · rintro _ ⟨d, ⟨n, rfl⟩, rfl⟩
    exact (t _).property
  · exact (infinite_range_of_injective fun _ _ he ↦ by have := hw he; omega).image hg.injOn
  intro j y
  have aux (d : D) (hd : b j (child y d) ∈ g '' C r) : j = i ∧ y = x ∧ d ∈ C r := by
    obtain ⟨e, he, he'⟩ := hd
    obtain ⟨h1, h2⟩ := b.inj he'
    obtain ⟨h3, h4⟩ := Prod.mk.inj (splitPoint.symm.injective h2)
    exact ⟨h1.symm, h3.symm, h4 ▸ he⟩
  by_cases e : j = i ∧ y = x
  · rcases e with ⟨rfl, rfl⟩
    exact (show ∀ᶠ d in (u j y : Filter D), d ∉ C r from hr).mono
      fun d hd h ↦ hd (aux d h).2.2
  exact Eventually.of_forall fun d hd ↦ e ⟨(aux d hd).1, (aux d hd).2.1⟩

/-- Every convergent sequence of distinct points would have an infinite
closed subsequence avoiding its limit. -/
theorem not_sequence : ¬ HasNontrivialConvergentSequence Space := by
  intro h
  obtain ⟨f, z, hi, ht⟩ := h.out
  obtain ⟨B, hs, hb, hc⟩ := thin
    ((infinite_range_of_injective hi).sdiff (finite_singleton z))
  have hz : z ∈ Bᶜ := fun h ↦ (hs h).2 rfl
  obtain ⟨m, hm⟩ := eventually_atTop.1 (ht.eventually (hc.isOpen_compl.mem_nhds hz))
  apply hb
  apply ((finite_Iio m).image f).subset
  intro y hy
  obtain ⟨n, hn⟩ := (hs hy).1
  exact ⟨n, lt_of_not_ge fun he ↦ hm n he (hn.symm ▸ hy), hn⟩

private theorem block_cases {f : Space → Space} (hf : Continuous f) (i : ℕ) :
    (∀ x, f (b i x) = b i x) ∨ ∃ z, ∀ x, f (b i x) = z := by
  have hits (A B : Set Space) (ha : IsOpen A) (hb : IsOpen B)
      (hm : ∃ x, f (b i x) ∈ A) (hn : ∃ y, f (b i y) ∈ B) : (A ∩ B).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := meet ((op.mp (ha.preimage hf)).block i)
      ((op.mp (hb.preimage hf)).block i) hm hn
    exact ⟨f (b i x), hx, hx'⟩
  have alt : (∃ j, ∀ x, ∃ y, f (b i x) = b j y) ∨ (∀ x, f (b i x) = q) := by
    by_cases h : ∃ n x, f (b i x) ∈ range (b (n+1))
    · obtain ⟨n, x, hx⟩ := h
      left
      refine ⟨n+1, fun y ↦ ?_⟩
      by_cases hy : f (b i y) ∈ range (b (n+1))
      · obtain ⟨z, hz⟩ := hy
        exact ⟨z, hz.symm⟩
      obtain ⟨_, ha, hb⟩ := hits _ _ (clopen n).isOpen (clopen n).isClosed.isOpen_compl
        ⟨x, hx⟩ ⟨y, hy⟩
      exact (hb ha).elim
    push Not at h
    have he (x) : f (b i x) = q ∨ ∃ y, f (b i x) = b 0 y := by
      cases e : f (b i x) with
      | q => exact .inl rfl
      | b j y =>
        cases j with
        | zero => exact .inr ⟨y, rfl⟩
        | succ n => exact (h n x ⟨_, e.symm⟩).elim
    by_cases hq : ∃ x, f (b i x) = q
    · obtain ⟨x, hx⟩ := hq
      right
      intro y
      by_contra hy
      have h0 := restrict_open (i := 0) (U := ∅) (opens_of_none (by simp))
      obtain ⟨w, hw, hw'⟩ := meet ((op.mp (h0.preimage hf)).block i)
        ((op.mp (isOpen_compl_singleton (x := q) |>.preimage hf)).block i)
        ⟨x, by simp [hx]⟩ ⟨y, hy⟩
      obtain ⟨t, ht⟩ := (he w).resolve_left hw'
      exact hw t ht
    exact .inl ⟨0, fun x ↦ (he x).resolve_left fun eq ↦ hq ⟨x, eq⟩⟩
  rcases alt with ⟨j, hj⟩ | hj
  · choose g hg using hj
    have hcont (V : Set ℕ) (hv : BlockOpen j V) : BlockOpen i (g ⁻¹' V) := by
      have he := (op.mp ((restrict_open hv).preimage hf)).block i
      convert he using 1
      ext x
      simp [hg]
    rcases classify_blocks hcont with ⟨z, hz⟩ | ⟨rfl, rfl⟩
    · exact .inr ⟨b j z, fun x ↦ by rw [hg, hz]⟩
    exact .inl hg
  exact .inr ⟨q, hj⟩

private def exceptChildren (r : ℕ) : Set ℕ := {x | x ≠ r ∧ (splitPoint x).1 ≠ r}

private theorem large_exceptChildren {x r : ℕ} (h : x ≠ r) : Large i (exceptChildren r) x := by
  filter_upwards [avoid i x _ (finite_singleton r)] with d hd
  exact ⟨hd, by simpa [child]⟩

private theorem exceptChildren_open (i r : ℕ) : BlockOpen i (exceptChildren r) := by
  refine ⟨fun _ h ↦ large_exceptChildren h.1, fun _ ↦ ?_⟩
  filter_upwards [(finite_singleton r).compl_mem_cofinite] with x hx
  exact large_exceptChildren hx

private theorem not_large_exceptChildren (i r : ℕ) : ¬Large i (exceptChildren r) r := by
  intro h
  obtain ⟨d, _, hn⟩ := h.exists
  simp [child] at hn

private def sides (r : ℕ) : Set Space :=
  {z | match z with
    | q => r = 0
    | b 0 _ => r = 1
    | b (_+1) x => x ∈ exceptChildren r}

private theorem sides_open (r : ℕ) : IsOpen (sides r) := by
  apply op.mpr
  constructor
  · rintro (_ | n)
    · by_cases h : r = 1
      · exact opens_of_all fun _ ↦ h
      exact opens_of_none fun _ ↦ h
    exact exceptChildren_open _ _
  · intro h
    change r = 1 at h
    subst r
    exact Eventually.of_forall fun _ ↦ large_exceptChildren zero_ne_one
  intro h
  change r = 0 at h
  subst r
  exact Eventually.of_forall fun _ ↦ large_exceptChildren one_ne_zero

private theorem tests (z : Space) : ∃ U : Set Space, IsOpen U ∧ z ∈ U ∧
    ∃ r ∈ ({0, 1} : Set ℕ), ∀ᶠ n in atTop, ¬Large (n+1) (b (n+1) ⁻¹' U) r := by
  match z with
  | q => exact ⟨sides 0, sides_open _, rfl, 0, by simp,
      Eventually.of_forall fun _ ↦ not_large_exceptChildren _ _⟩
  | b 0 _ => exact ⟨sides 1, sides_open _, rfl, 1, by simp,
      Eventually.of_forall fun _ ↦ not_large_exceptChildren _ _⟩
  | b (m+1) x =>
    refine ⟨_, (clopen m).isOpen, mem_range_self x, 0, by simp, ?_⟩
    filter_upwards [eventually_gt_atTop m] with n hn hl
    obtain ⟨d, y, hy⟩ := hl.exists
    exact hn.ne (Nat.succ.inj (b.inj hy).1)

private theorem tail_at {U : Set Space} (hu : IsOpen U) {r : ℕ}
    (hr : r ∈ ({0, 1} : Set ℕ)) (hx : (if r = 0 then p else q) ∈ U) : Tail U r := by
  rcases hr with rfl | hr
  · exact (op.mp hu).first hx
  change r = 1 at hr
  subst r
  exact (op.mp hu).second hx

private theorem eventual_constant_values {f : Space → Space} (hf : Continuous f) {r : ℕ}
    (hr : r ∈ ({0, 1} : Set ℕ)) :
    ∀ᶠ n in atTop, ∀ z, (∀ x, f (b (n+1) x) = z) → z = f (if r = 0 then p else q) := by
  let a := f (if r = 0 then p else q)
  let A : Set Space := {z | z ≠ a ∧ ∃ n, ∀ x, f (b (n+1) x) = z}
  have aux {B : Set Space} (hs : B ⊆ A) (hc : IsClosed B) :
      ∀ᶠ n in atTop, ∀ z ∈ B, ¬∀ x, f (b (n+1) x) = z := by
    have hm : a ∈ Bᶜ := fun h ↦ (hs h).1 rfl
    filter_upwards [tail_at (hc.isOpen_compl.preimage hf) hr hm] with n hn z hz he
    obtain ⟨d, hd⟩ := hn.exists
    exact hd ((he _).symm ▸ hz)
  have ha : A.Finite := by
    by_contra h
    obtain ⟨B, hs, hb, hc⟩ := thin (show A.Infinite from h)
    obtain ⟨m, hm⟩ := eventually_atTop.1 (aux hs hc)
    apply hb
    apply ((finite_Iio m).image (fun n ↦ f (b (n+1) 0))).subset
    intro z hz
    obtain ⟨n, hn⟩ := (hs hz).2
    exact ⟨n, lt_of_not_ge fun h ↦ hm n h z hz hn, hn _⟩
  filter_upwards [aux (B := A) subset_rfl ha.isClosed] with n hn z hz
  exact by_contra fun h ↦ hn z ⟨h, n, hz⟩ hz

private theorem eventually_uniform {f : Space → Space} (hf : Continuous f) :
    (∀ᶠ n in atTop, ∀ x, f (b (n+1) x) = b (n+1) x) ∨
    (∀ᶠ n in atTop, ∀ x, f (b (n+1) x) = f p) := by
  have hp : ∀ᶠ n in atTop, ∀ z, (∀ x, f (b (n+1) x) = z) → z = f p :=
    eventual_constant_values hf (r := 0) (by simp)
  by_cases he : f p = f q
  · right
    obtain ⟨U, hu, hz, r, hr, ht⟩ := tests (f p)
    have hm : (if r = 0 then p else q) ∈ f ⁻¹' U := by split <;> simp_all
    filter_upwards [hp, ht, tail_at (hu.preimage hf) hr hm] with n hn hbad hlarge
    rcases block_cases hf (n+1) with hid | ⟨z, hz⟩
    · exact (hbad (hlarge.mono fun d h ↦ show b (n+1) (child r d) ∈ U from
        (hid _) ▸ (show f (b (n+1) (child r d)) ∈ U from h))).elim
    exact fun x ↦ (hz x).trans (hn z hz)
  left
  have hq : ∀ᶠ n in atTop, ∀ z, (∀ x, f (b (n+1) x) = z) → z = f q :=
    eventual_constant_values hf (r := 1) (by simp)
  filter_upwards [hp, hq] with n hn hn'
  rcases block_cases hf (n+1) with hid | ⟨z, hz⟩
  · exact hid
  exact (he ((hn z hz).symm.trans (hn' z hz))).elim

private def decode (v : Option Space) (z : Space) : Space := v.getD z

/-- Countably many finite descriptions suffice for all self-maps. -/
theorem countableMaps : CountableEndomorphisms Space := by
  let Code := Σ m : ℕ, Space × Option Space × (Fin m → Option Space)
  let applyCode : Code → Space → Space := fun ⟨m, z, a, t⟩ y ↦
    match y with
    | q => z
    | b i x => decode (if h : i < m then t ⟨i,h⟩ else a) (b i x)
  have hex (f : C(Space, Space)) : ∃ c, (f : Space → Space) = applyCode c := by
    have hp (i : ℕ) : ∃ a, ∀ x, f (b i x) = decode a (b i x) := by
      rcases block_cases f.continuous i with h | ⟨z, hz⟩
      · exact ⟨none, h⟩
      exact ⟨some z, hz⟩
    choose t ht using hp
    obtain ⟨a, n, hn⟩ : ∃ a, ∃ n, ∀ m ≥ n, ∀ x, f (b (m+1) x) = decode a (b (m+1) x) := by
      rcases eventually_uniform f.continuous with h | h
      · exact ⟨none, eventually_atTop.1 h⟩
      exact ⟨some (f p), eventually_atTop.1 h⟩
    refine ⟨⟨n+1, f q, a, fun i ↦ t i⟩, ?_⟩
    funext y
    cases y with
    | q => rfl
    | b i x =>
      by_cases hi : i < n+1
      · simpa [applyCode, hi] using ht i x
      cases i with
      | zero => omega
      | succ m => simpa [applyCode, hi] using hn m (by omega) x
  choose code hc using hex
  refine ⟨Function.Injective.countable (f := code) fun f g h ↦ DFunLike.coe_injective ?_⟩
  rw [hc, hc, h]

/-! ## Quasicomponents and cozero sets -/

private theorem separate : q ∉ connectedComponent p := by
  intro h
  have h0 := restrict_open (i := 0) (U := ∅) (opens_of_none (by simp))
  obtain ⟨y, hy, hy', hy''⟩ := isPreconnected_connectedComponent (x := p)
    _ {q}ᶜ h0 isOpen_compl_singleton
    (fun z _ ↦ by by_cases hz : z = q <;> simp [hz]) ⟨q, h, by simp⟩
    ⟨p, mem_connectedComponent, by simp [p]⟩
  match y with
  | q => exact hy'' rfl
  | b 0 x => exact hy' x rfl
  | b (n+1) x =>
    exact ((clopen n).compl.connectedComponent_subset
      (show p ∈ (range (b (n+1)))ᶜ by simp [p]) hy) (mem_range_self _)

/-- The two limits belong to different components but have the same clopen neighbourhoods. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents Space := by
  intro h
  obtain ⟨U, hu, hp, hq⟩ := h.out separate
  obtain ⟨n, hn, hn'⟩ := (((op.mp hu.isOpen).first hp).and
    ((op.mp hu.compl.isOpen).second hq)).exists
  obtain ⟨d, hd⟩ := hn.exists
  obtain ⟨e, he⟩ := hn'.exists
  obtain ⟨x, hx, hx'⟩ := meet ((op.mp hu.isOpen).block (n+1))
    ((op.mp hu.compl.isOpen).block (n+1)) ⟨_, hd⟩ ⟨_, he⟩
  exact hx' hx

/-- Union of the positive blocks picked out by a sequence of indices. -/
def part (g : ℕ → ℕ) := ⋃ n, range (b (g n + 1))

/-- Any such union is cozero. -/
theorem cozero_part (g : ℕ → ℕ) : IsCozero (part g) := by
  rw [part, ← sUnion_range]
  refine isCozero_sUnion (countable_range _) ?_
  rintro _ ⟨n, rfl⟩
  exact clopen_zero (clopen (g n)).compl

private theorem accum_part (g : ℕ → ℕ) (hg : Tendsto g atTop atTop) :
    p ∈ closure (part g) := by
  refine mem_closure_iff.mpr fun U hu hp ↦ ?_
  obtain ⟨n, hn⟩ := (hg.eventually ((op.mp hu).first hp)).exists
  obtain ⟨d, hd⟩ := hn.exists
  exact ⟨_, hd, mem_iUnion.mpr ⟨n, mem_range_self _⟩⟩

/-- Even and odd subfamilies have a common accumulation point. -/
theorem not_fSpace : ¬ FSpace Space := by
  intro h
  let r (n : ℕ) := 2 * n
  let s (n : ℕ) := 2 * n + 1
  obtain ⟨f, hf⟩ := cozero_repr (cozero_part r)
  obtain ⟨g, hg⟩ := cozero_repr (cozero_part s)
  have hd := h.out f g
  rw [hf, hg] at hd
  apply disjoint_left.mp (hd ?_) (accum_part r ?_) (accum_part s ?_)
  · refine disjoint_left.mpr fun z h1 h2 ↦ ?_
    obtain ⟨n, x, e⟩ := mem_iUnion.mp h1
    obtain ⟨m, y, e'⟩ := mem_iUnion.mp h2
    have he := (b.inj (e.trans e'.symm)).1
    unfold r s at he
    omega
  · exact tendsto_atTop_mono (fun n ↦ show n ≤ r n by unfold r; omega) tendsto_id
  · exact tendsto_atTop_mono (fun n ↦ show n ≤ s n by unfold s; omega) tendsto_id

private theorem interior_zero : IsOpen (b 0 '' ({0} : Set ℕ)ᶜ) := by
  refine op.mpr ⟨?_, by simp [p], by simp⟩
  rintro (_ | i)
  · rw [(b_inj 0).preimage_image]
    exact singleton_compl _ _
  exact opens_of_none (by simp)

/-- A cozero set avoiding every positive block also misses the open part
of the zeroth block. -/
theorem not_cozeroComplemented : ¬ CozeroComplementedSpace Space := by
  intro h
  obtain ⟨V, hv, hd, hden⟩ := h.out _ (cozero_part id)
  obtain ⟨z, ⟨x, _, rfl⟩, hz⟩ := mem_closure_iff.mp (hden (b 0 1)) _
    interior_zero (mem_image_of_mem _ (by simp))
  have hn : b 0 x ∈ V := hz.resolve_left (by simp [part])
  have hp : p ∉ V := by
    intro hp
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (accum_part id tendsto_id) _ hv.isOpen hp
    exact disjoint_left.mp hd hy' hy
  obtain ⟨f, hf⟩ := cozero_repr hv
  rw [← hf] at hn hp
  have hx : f (b 0 x) ≠ f p := by
    change f (b 0 x) ≠ 0 at hn
    change ¬ f p ≠ 0 at hp
    exact (not_not.mp hp).symm ▸ hn
  obtain ⟨U, W, hu, hw, hx, hp', hdisj⟩ := t2_separation hx
  obtain ⟨y, hy, hy'⟩ := meet ((op.mp (hu.preimage f.continuous)).block 0)
    ((op.mp (hw.preimage f.continuous)).block 0) ⟨x, hx⟩ ⟨0, hp'⟩
  exact disjoint_left.mp hdisj hy hy'

end TopologyByExample.FewMapsLimits
