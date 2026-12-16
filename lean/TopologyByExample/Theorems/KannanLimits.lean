/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableMapsPairs

/-!
# A space with few self-maps and infinitely many limits of a sequence

Every point of a second copy of the Kannan–Rajagopalan–Hart space is made
a limit of the nonnegative roots of the first. Projection onto the first
copy constrains all continuous self-maps. The common sequence excludes
every finite bound on covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- In a T₁ space with covering dimension at most n, a sequence has at most
n + 1 different limits. -/
theorem limits_of_dimension {X : Type*} [TopologicalSpace X] [T1Space X] {n : ℕ}
    (h : CoveringDimLe X n) (v : ℕ → X) (p : Fin (n + 2) → X)
    (ht : ∀ i, Tendsto v atTop (𝓝 (p i))) : ¬ Function.Injective p := by
  intro hi
  let U : Fin (n + 2) → Set X := fun i ↦ (p '' {i}ᶜ)ᶜ
  have ho (i) : IsOpen (U i) := ((toFinite _).image p).isClosed.isOpen_compl
  have hu (i j) : p i ∈ U j ↔ i = j := by simp [U, hi.mem_set_image]
  have hc : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases he : x ∈ range p
    · obtain ⟨i, rfl⟩ := he
      exact mem_iUnion.mpr ⟨i, (hu _ _).mpr rfl⟩
    exact mem_iUnion.mpr ⟨0, fun hm ↦ he (image_subset_range _ _ hm)⟩
  obtain ⟨V, hv, hs, he, hord⟩ := h _ U ho hc
  have hp (i) : p i ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm ▸ mem_univ (p i))
    exact (hu i j).mp (hs j hj) |>.symm ▸ hj
  have hall : ∀ᶠ k in atTop, ∀ i, v k ∈ V i :=
    eventually_all.mpr fun i ↦ (ht i) ((hv i).mem_nhds (hp i))
  obtain ⟨k, hk⟩ := hall.exists
  have hu' : {i | v k ∈ V i} = univ := eq_univ_of_forall hk
  simpa [hu'] using hord (v k)

namespace KannanLimits

open Kannan.Space

/-- Two copies of the Kannan–Rajagopalan–Hart space. -/
inductive Space
  | old (x : Kannan.Space)
  | extra (x : Kannan.Space)

open Space

instance : Countable Space := by
  let f : Space → Bool × Kannan.Space
    | old x => (false, x)
    | extra x => (true, x)
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

instance : Nontrivial Space := ⟨old top, extra top, by simp⟩

/-- The nonnegative roots in the first copy. -/
def roots (n : ℕ) : Space := old (pt n [])

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ IsOpen (extra ⁻¹' U) ∧
    ∀ x, extra x ∈ U → ∀ᶠ n in atTop, roots n ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, hu.2.1.inter hv.2.1,
    fun x h ↦ (hu.2.2 x h.1).and (hv.2.2 x h.2)⟩
  isOpen_sUnion U hu := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).2.1
    intro x h
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv).2.2 x ht).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- Open sets meeting the second copy contain the tail of the roots. -/
theorem open_iff {U : Set Space} : IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ IsOpen (extra ⁻¹' U) ∧
    ∀ x, extra x ∈ U → ∀ᶠ n in atTop, roots n ∈ U := Iff.rfl

private theorem continuous_old : Continuous old :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

private theorem continuous_extra : Continuous extra :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2.1

instance : T1Space Space := by
  constructor
  intro p
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  refine ⟨?_, ?_, ?_⟩
  · cases p with
    | old x =>
      rw [show old ⁻¹' {old x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    | extra x =>
      rw [show old ⁻¹' {extra x}ᶜ = univ by ext z; simp]
      exact isOpen_univ
  · cases p with
    | extra x =>
      rw [show extra ⁻¹' {extra x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    | old x =>
      rw [show extra ⁻¹' {old x}ᶜ = univ by ext z; simp]
      exact isOpen_univ
  intro _ _
  have hi : Function.Injective roots := fun i j e ↦ by simpa [roots] using e
  have hf := ((finite_singleton p).preimage hi.injOn).compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at hf
  exact hf

/-- Infinitely many different limits force unbounded covering dimension. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  apply limits_of_dimension hn roots (fun i ↦ extra (pt (i.val : ℤ) []))
  · intro i
    exact tendsto_nhds.mpr fun _ ho hx ↦ (open_iff.mp ho).2.2 _ hx
  intro i j he
  exact Fin.ext (by exact_mod_cast (pt.inj (extra.inj he)).1)

/-- Collapse the second copy to the positive end of the first. -/
def project : Space → Kannan.Space
  | old x => x
  | extra _ => top

private theorem continuous_project : Continuous project := by
  apply continuous_def.mpr
  intro U hu
  refine open_iff.mpr ⟨hu, (show IsOpen ((fun _ : Kannan.Space ↦ top) ⁻¹' U) from
    hu.preimage continuous_const), ?_⟩
  intro x hx
  exact (tendsto_natCast_atTop_atTop.eventually ((Kannan.open_iff.mp hu).upper hx)).mono
    fun _ h ↦ h []

private theorem old_open : IsOpen (range old) := by
  apply open_iff.mpr
  simp [show extra ⁻¹' range old = ∅ by ext x; simp]

private theorem extra_trace {U : Set Kannan.Space} (hu : IsOpen U) :
    IsOpen (range old ∪ extra '' U) := by
  refine open_iff.mpr ⟨?_, ?_, fun _ _ ↦ Eventually.of_forall fun n ↦
    .inl (mem_range_self _)⟩
  · rw [show old ⁻¹' (range old ∪ extra '' U) = univ by ext; simp]
    exact isOpen_univ
  rw [show extra ⁻¹' (range old ∪ extra '' U) = U by ext; simp]
  exact hu

private theorem classify {f : Kannan.Space → Space} (hf : Continuous f)
    {t : Kannan.Space} (he : ∀ x, project (f x) = t) :
    f = extra ∨ ∀ x, f x = f top := by
  have hc : IsClopen (f ⁻¹' range old) := by
    have he' : f ⁻¹' range old = f ⁻¹' {old t} := by
      ext x
      have h := he x
      cases h' : f x <;> simp_all [project]
    exact ⟨he'.symm ▸ (isClosed_singleton.preimage hf), old_open.preimage hf⟩
  rcases preconnectedSpace_iff_clopen.mp Kannan.connected _ hc with hem | hall
  · have hx (x) : ∃ y, f x = extra y := by
      cases h : f x with
      | extra y => exact ⟨y, rfl⟩
      | old y =>
        have : x ∈ f ⁻¹' range old := ⟨y, h.symm⟩
        simp [hem] at this
    choose g hg using hx
    have hg' : Continuous g := by
      apply continuous_def.mpr
      intro U hu
      rw [show g ⁻¹' U = f ⁻¹' (range old ∪ extra '' U) by ext z; simp [hg z]]
      exact (extra_trace hu).preimage hf
    rcases Kannan.rigid g hg' with h | ⟨y, hy⟩
    · exact .inl (funext fun x ↦ (hg x).trans (congrArg extra (congrFun h x)))
    exact .inr (fun x ↦ by rw [hg x, hg top, hy x, hy top])
  have hx (x) : f x = old t := by
    obtain ⟨y, hy⟩ := (show x ∈ f ⁻¹' range old from hall.symm ▸ mem_univ x)
    rw [← hy]
    have h := he x
    rw [← hy] at h
    exact congrArg old h
  exact .inr (fun x ↦ (hx x).trans (hx top).symm)

private theorem countable_from : Countable C(Kannan.Space, Space) := by
  have : Countable C(Kannan.Space, Kannan.Space) := CountableEndomorphisms.out
  let r : C(Kannan.Space, Space) → C(Kannan.Space, Kannan.Space) := fun f ↦
    ⟨project ∘ f, continuous_project.comp f.continuous⟩
  refine Function.Injective.countable (f := fun f ↦ (r f, f top, f bot)) ?_
  intro f g he
  obtain ⟨he, ht, hb⟩ := Prod.mk.inj he |>.imp_right Prod.mk.inj
  ext x
  rcases Kannan.rigid (r f) (r f).continuous with hi | ⟨t, hc⟩
  · by_cases hx : x = top
    · exact hx.symm ▸ ht
    have hf : project (f x) = x := congrFun hi x
    have hg : project (g x) = x := (DFunLike.congr_fun he.symm x).trans hf
    cases ef : f x <;> cases eg : g x <;> simp_all [project]
  have hg : ∀ y, project (g y) = t := fun y ↦ (DFunLike.congr_fun he.symm y).trans (hc y)
  rcases classify f.continuous hc with hf | hf <;>
    rcases classify g.continuous hg with hg | hg
  · simp [hf, hg]
  · have h := (hb.trans (hg bot)).trans ht.symm
    simp [hf] at h
  · have h := (hb.symm.trans (hf bot)).trans ht
    simp [hg] at h
  exact (hf x).trans (ht.trans (hg x).symm)

/-- A map on the union is determined by its restrictions to the two copies. -/
theorem countableMaps : CountableEndomorphisms Space := by
  have := countable_from
  let r : C(Space, Space) → C(Kannan.Space, Space) × C(Kannan.Space, Space) := fun f ↦
    (⟨f ∘ old, f.continuous.comp continuous_old⟩,
     ⟨f ∘ extra, f.continuous.comp continuous_extra⟩)
  refine ⟨Function.Injective.countable (f := r) ?_⟩
  intro f g he
  ext x
  cases x with
  | old y => exact DFunLike.congr_fun (congrArg Prod.fst he) y
  | extra y => exact DFunLike.congr_fun (congrArg Prod.snd he) y

end KannanLimits

end TopologyByExample
