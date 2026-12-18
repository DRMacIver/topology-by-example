/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Category
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Analysis.SpecialFunctions.Exp
public import TopologyByExample.Theorems.Connectedness

/-!
# A comb with the weak topology

Attach a copy of the real line at each of a sequence of points converging to the
origin of another line. The final topology gives a sequential space in which no
sequence in the off-axis part tends to the origin of the axis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- The comb of lines with the final topology. -/
inductive WeakComb
  | spine (x : ℝ)
  | branch (n : ℕ) (t : ℝ) (ht : t ≠ 0)

namespace WeakComb

/-- The attachment point of the nth line. -/
def mark (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

theorem mark_pos (n : ℕ) : 0 < mark n := by unfold mark; positivity

theorem mark_injective : Function.Injective mark := by
  intro n m h
  simpa [mark,one_div] using h

/-- The inclusion of the nth line. -/
def hair (n : ℕ) (t : ℝ) : WeakComb :=
  if h : t = 0 then spine (mark n) else branch n t h

@[simp]
theorem hair_zero (n : ℕ) : hair n 0 = spine (mark n) := by simp [hair]

theorem hair_ne {n : ℕ} {t : ℝ} (h : t ≠ 0) : hair n t = branch n t h := by simp [hair,h]

/-- The parametrisation by a disjoint union of lines. -/
def q : (Σ _ : Option ℕ, ℝ) → WeakComb
  | ⟨none,t⟩ => spine t
  | ⟨some n,t⟩ => hair n t

instance : TopologicalSpace WeakComb := .coinduced q inferInstance

theorem quotient : IsQuotientMap q := by
  refine ⟨⟨rfl⟩,?_⟩
  intro x
  cases x with
  | spine t => exact ⟨⟨none,t⟩,rfl⟩
  | branch n t h => exact ⟨⟨some n,t⟩,hair_ne h⟩

theorem open_iff {A : Set WeakComb} :
    IsOpen A ↔ IsOpen (spine ⁻¹' A) ∧ ∀ n, IsOpen (hair n ⁻¹' A) := by
  change IsOpen (q ⁻¹' A) ↔ _
  rw [isOpen_sigma_iff]
  exact ⟨fun h ↦ ⟨h none,fun n ↦ h (some n)⟩,fun h i ↦ by
    cases i with
    | none => exact h.1
    | some n => exact h.2 n⟩

theorem closed_iff {A : Set WeakComb} :
    IsClosed A ↔ IsClosed (spine ⁻¹' A) ∧ ∀ n, IsClosed (hair n ⁻¹' A) := by
  simp only [← isOpen_compl_iff,open_iff,preimage_compl]

theorem continuous_iff {Y : Type*} [TopologicalSpace Y] {f : WeakComb → Y} :
    Continuous f ↔ Continuous (f ∘ spine) ∧ ∀ n, Continuous (f ∘ hair n) := by
  rw [quotient.continuous_iff,continuous_sigma_iff]
  exact ⟨fun h ↦ ⟨h none,fun n ↦ h (some n)⟩,fun h i ↦ by
    cases i with
    | none => exact h.1
    | some n => exact h.2 n⟩

theorem continuous_spine : Continuous spine :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

theorem continuous_hair (n : ℕ) : Continuous (hair n) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2 n

instance : Nontrivial WeakComb :=
  ⟨⟨spine 0,spine 1,fun h ↦ zero_ne_one (spine.inj h)⟩⟩

instance : SequentialSpace WeakComb := quotient.sequentialSpace

instance : LocallyPathConnectedSpace WeakComb := quotient.locallyPathConnectedSpace

instance : SeparableSpace WeakComb :=
  quotient.surjective.denseRange.separableSpace quotient.continuous

instance : SigmaCompactSpace WeakComb := by
  rw [← isSigmaCompact_univ_iff, ← quotient.surjective.range_eq]
  exact isSigmaCompact_range quotient.continuous

instance : HereditarilyLindelofSpace WeakComb := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro A _
  have h := (HereditarilyLindelofSpace.isLindelof (q ⁻¹' A)).image quotient.continuous
  rwa [image_preimage_eq _ quotient.surjective] at h

private theorem joined_origin (z : WeakComb) : Joined (spine 0) z := by
  have h (x : ℝ) := (PathConnectedSpace.joined (0 : ℝ) x).map continuous_spine
  cases z with
  | spine t => exact h t
  | branch n t ht =>
    refine (h (mark n)).trans ?_
    simpa only [hair_zero,hair_ne ht] using
      (PathConnectedSpace.joined (0 : ℝ) t).map (continuous_hair n)

instance : PathConnectedSpace WeakComb :=
  ⟨inferInstance,fun x y ↦ (joined_origin x).symm.trans (joined_origin y)⟩


/-- The coordinate on the spine, extended linearly along each attached line. -/
def coord (m : ℝ) : WeakComb → ℝ
  | spine x => x
  | branch n t _ => mark n + m * t

@[simp]
theorem coord_spine (x m : ℝ) : coord m (spine x) = x := rfl

@[simp]
theorem coord_hair (n : ℕ) (t m : ℝ) : coord m (hair n t) = mark n + m * t := by
  by_cases h : t = 0
  · simp [h]
  · rw [hair_ne h]
    rfl

theorem continuous_coord (m : ℝ) : Continuous (coord m) := by
  refine continuous_iff.mpr ⟨continuous_id,fun n ↦ ?_⟩
  simp only [Function.comp_def,coord_hair]
  fun_prop

theorem coord_injective : Function.Injective (fun x ↦ (coord 1 x,coord (-1) x)) := by
  intro x y h; cases x <;> cases y <;> simp only [coord,Prod.mk.injEq,one_mul,neg_mul,and_self] at h
  · exact congrArg spine h
  · rename_i _ _ s hs
    exact (hs (by linarith)).elim
  · rename_i _ t ht _
    exact (ht (by linarith)).elim
  · rename_i n t ht m s hs
    have hm : n = m := mark_injective (by linarith)
    have he : t = s := by linarith
    subst n t
    rfl

instance : T2Space WeakComb :=
  T2Space.of_injective_continuous coord_injective
    ((continuous_coord _).prodMk (continuous_coord _))

theorem hair_injective (n : ℕ) : Function.Injective (hair n) := by
  intro t s h
  simpa using congrArg (coord 1) h

theorem not_frechet : ¬ FrechetUrysohnSpace WeakComb := by
  intro h
  let A := (range spine)ᶜ
  have hm (n : ℕ) : spine (mark n) ∈ closure A := by
    rw [← hair_zero]
    have hsub : hair n '' ({0}ᶜ : Set ℝ) ⊆ A := by
      rintro _ ⟨t,ht,rfl⟩ ⟨x,e⟩
      rw [hair_ne ht] at e
      cases e
    have hcl : (0 : ℝ) ∈ closure ({0}ᶜ : Set ℝ) := by
      rw [closure_compl_singleton]
      trivial
    exact closure_mono hsub (image_closure_subset_closure_image (continuous_hair n)
      (mem_image_of_mem _ hcl))
  have h0 : spine 0 ∈ closure A :=
    isClosed_closure.mem_of_tendsto
      ((continuous_spine.tendsto 0).comp (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)))
      (Eventually.of_forall hm)
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp h0
  have hc : IsClosed (range u) := by
    apply closed_iff.mpr
    constructor
    · have he : spine ⁻¹' range u = ∅ := eq_empty_of_forall_notMem
        fun x ⟨n,h⟩ ↦ hu n ⟨x,h.symm⟩
      rw [he]
      exact isClosed_empty
    · intro n
      have hev := ((continuous_coord 0).tendsto _ |>.comp ht).eventually
        (isOpen_compl_singleton.mem_nhds (show coord 0 (spine 0) ∈ {mark n}ᶜ
          from (mark_pos n).ne))
      obtain ⟨k,hk⟩ := eventually_atTop.1 hev
      have hi : hair n ⁻¹' range u ⊆ hair n ⁻¹' (u '' Iio k) := by
        rintro t ⟨j,hj⟩
        refine ⟨j,lt_of_not_ge (fun h ↦ hk j h ?_),hj⟩
        simp [hj]
      exact (((finite_Iio k).image _).preimage (hair_injective n).injOn |>.subset hi).isClosed
  obtain ⟨n,hn⟩ := hc.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self _)
  exact hu n ⟨0,hn.symm⟩


private def extend (g : ℝ → unitInterval) (f : ℕ → ℝ → unitInterval) : WeakComb → unitInterval
  | spine x => g x
  | branch n t _ => f n t

private theorem continuous_extend {g : ℝ → unitInterval} {f : ℕ → ℝ → unitInterval}
    (hg : Continuous g) (hf : ∀ n, Continuous (f n)) (h : ∀ n, f n 0 = g (mark n)) :
    Continuous (extend g f) := by
  refine continuous_iff.mpr ⟨hg,fun n ↦ ?_⟩
  have e : extend g f ∘ hair n = f n := by
    ext1 t
    by_cases ht : t = 0
    · simp [ht,extend,h]
    · rw [Function.comp_apply,hair_ne ht]
      rfl
  rw [e]
  exact hf n

instance : CompletelyRegularSpace WeakComb := by
  rw [completelyRegularSpace_iff_isOpen]
  intro z U hU hz
  obtain ⟨hS,hH⟩ := open_iff.mp hU
  cases z with
  | spine x =>
    obtain ⟨g,hg,hg0,hg1⟩ := CompletelyRegularSpace.completely_regular_isOpen
      x _ hS hz
    have aux (n : ℕ) : ∃ f : ℝ → unitInterval, Continuous f ∧ f 0 = g (mark n) ∧
        EqOn f 1 (hair n ⁻¹' U)ᶜ := by
      by_cases h : hair n 0 ∈ U
      · obtain ⟨p,hp,hp0,hp1⟩ := CompletelyRegularSpace.completely_regular_isOpen
          0 _ (hH n) h
        refine ⟨fun t ↦ max (g (mark n)) (p t),continuous_const.max hp,?_,?_⟩
        · change max _ _ = g (mark n)
          rw [hp0,max_eq_left (show (0 : unitInterval) ≤ g (mark n) from bot_le)]
        · intro t ht
          change max _ _ = (1 : unitInterval)
          rw [show p t = 1 from hp1 ht,max_eq_right (show g (mark n) ≤ 1 from le_top)]
      · rw [hair_zero] at h
        exact ⟨1,continuous_const,(hg1 h).symm,fun _ _ ↦ rfl⟩
    choose f hf hf0 hf1 using aux
    refine ⟨extend g f,continuous_extend hg hf hf0,hg0,?_⟩
    intro y hy
    cases y with
    | spine t => exact hg1 hy
    | branch n t ht =>
      exact hf1 n (show hair n t ∉ U from (hair_ne ht).symm ▸ hy)
  | branch n t ht =>
    have hx : t ∈ (hair n ⁻¹' U) ∩ ({0}ᶜ : Set ℝ) :=
      ⟨by rwa [mem_preimage,hair_ne ht],ht⟩
    obtain ⟨p,hp,hp0,hp1⟩ := CompletelyRegularSpace.completely_regular_isOpen t _
      ((hH n).inter isOpen_compl_singleton) hx
    let f : ℕ → ℝ → unitInterval := fun i ↦ if i = n then p else 1
    have hf (i : ℕ) : Continuous (f i) := by
      unfold f
      split
      · exact hp
      · exact continuous_const
    have h0 : p 0 = 1 := hp1 (fun h ↦ h.2 rfl)
    have hf0 (i : ℕ) : f i 0 = 1 := by
      unfold f
      split
      · exact h0
      · rfl
    refine ⟨extend 1 f,continuous_extend continuous_const hf hf0,?_,?_⟩
    · simpa [extend,f] using hp0
    intro y hy
    cases y with
    | spine x => rfl
    | branch m s hs =>
      change f m s = 1
      by_cases hm : m = n
      · subst m
        simp only [f,ite_true]
        exact hp1 fun h ↦ hy ((hair_ne hs) ▸ (show hair n s ∈ U from h.1))
      · simp [f,hm]


instance : HasCountableDispersionSet WeakComb := by
  let D := range (fun q : ℚ ↦ spine q) ∪ ⋃ n : ℕ,
    (range (fun q : ℚ ↦ hair n (q - mark n)) ∪ range (fun q : ℚ ↦ hair n (mark n - q)))
  have hc : D.Countable := (countable_range _).union
    (countable_iUnion fun _ ↦ (countable_range _).union (countable_range _))
  have hd (x : WeakComb) (q : ℚ) (h : coord 1 x = q ∨ coord (-1) x = q) : x ∈ D := by
    cases x with
    | spine x =>
      simp only [coord_spine,or_self] at h
      exact Or.inl ⟨q,congrArg spine h.symm⟩
    | branch n t ht =>
      refine Or.inr (mem_iUnion.mpr ⟨n,?_⟩)
      simp only [coord,one_mul,neg_mul] at h
      rcases h with h | h
      · exact Or.inl ⟨q,by dsimp; rw [show (q : ℝ) - mark n = t from by linarith,hair_ne ht]⟩
      · exact Or.inr ⟨q,by dsimp; rw [show mark n - (q : ℝ) = t from by linarith,hair_ne ht]⟩
  refine ⟨D,hc,?_⟩
  intro A hA hp
  have eq (m : ℝ) (hm : m = 1 ∨ m = -1) {x y : WeakComb} (hx : x ∈ A) (hy : y ∈ A)
      (hlt : coord m x < coord m y) : False := by
    obtain ⟨q,hq,hq'⟩ := exists_rat_btwn hlt
    have hi := hp.image _ (continuous_coord m).continuousOn
    obtain ⟨z,hz,e⟩ := hi.ordConnected.out (mem_image_of_mem _ hx)
      (mem_image_of_mem _ hy) ⟨hq.le,hq'.le⟩
    apply hA hz
    apply hd z q
    rcases hm with rfl | rfl
    · exact Or.inl e
    · exact Or.inr e
  intro x hx y hy
  apply coord_injective
  have h (m : ℝ) (hm : m = 1 ∨ m = -1) : coord m x = coord m y :=
    le_antisymm (not_lt.mp (eq m hm hy hx)) (not_lt.mp (eq m hm hx hy))
  exact Prod.ext (h 1 (Or.inl rfl)) (h (-1) (Or.inr rfl))


theorem secondCategory : ¬ IsMeagre (univ : Set WeakComb) := by
  let f := hair 0 ∘ Real.exp
  have ho : IsOpenMap f := by
    intro U hU
    apply open_iff.mpr
    constructor
    · have he : spine ⁻¹' (f '' U) = ∅ := by
        ext t
        simp [f,hair,Real.exp_ne_zero]
      rw [he]
      exact isOpen_empty
    · intro n
      by_cases hn : n = 0
      · subst n
        rw [show f = hair 0 ∘ Real.exp from rfl, image_comp,preimage_image_eq _ (hair_injective _)]
        exact Real.isOpenEmbedding_exp.isOpenMap _ hU
      · have he : hair n ⁻¹' (f '' U) = ∅ := by
          ext t
          by_cases ht : t = 0
          · simp [ht,f,hair,Real.exp_ne_zero]
          · simp [ht,f,hair,Real.exp_ne_zero,Ne.symm hn]
        rw [he]
        exact isOpen_empty
  intro h
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    (IsMeagre.preimage_of_isOpenMap ((continuous_hair 0).comp Real.continuous_exp) ho h)

end WeakComb
end TopologyByExample
