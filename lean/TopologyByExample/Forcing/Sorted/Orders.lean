/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Orders whose conditions are sorted

In an order with a precaliber, uncountably many conditions contain uncountably many which are
pairwise compatible. This fails for the finite colourings of a Souslin tree. We consider a weaker
property. The conditions which are attached to a countable ordinal `u` are divided into sorts, and
the sorts are countable ordinals less than `u`, for almost all `u`. For each sort there is a natural
number `m` with the following property. Let `p₁, …, pₘ` be pairwise compatible conditions of this
sort which are attached to increasing ordinals, such that each of them is bounded by the next of
these ordinals. Then each later condition of this sort is compatible with one of the `pᵢ`.

If the order also satisfies the countable chain condition, then each uncountable family of
conditions contains such sequences of any finite length.

* `IsSorted`: the definition;
* `IsSorted.exists_chain`: the finite sequences.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel CccPrecaliber IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P R C I g : ZFSet.{u}}
  {Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Bd : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The relation `F` contains values of `f` on `A`. -/
def Follows (F f A : ZFSet.{u}) : Prop := ∀ u ∈ A, ∃ t, ZFSet.pair u t ∈ F ∧ ZFSet.pair u t ∈ f

/-- The square of `ω₁` has size `ℵ₁`. -/
theorem hasInjectionIn_square :
    HasInjectionIn N (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) :=
  hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In

/-- The conditions `p` and `q` have a common extension. -/
def Meet (P R p q : ZFSet.{u}) : Prop := ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R

/-- The conditions `p 0, …, p (m - 1)` are pairwise compatible, the ordinals `v i` increase, and the
condition `p i` has a bound less than the later ordinals. -/
structure IsChain (P R : ZFSet.{u}) (Bd : ZFSet.{u} → ZFSet.{u} → Prop) (v p : ℕ → ZFSet.{u})
    (m : ℕ) : Prop where
  mem : ∀ i < m, p i ∈ P
  lt : ∀ i j, i < j → j < m → v i ∈ v j
  bound : ∀ i j, i < j → j < m → ∃ β ∈ v j, Bd (p i) β
  meet : ∀ i j, i < j → j < m → Meet P R (p i) (p j)

/-- The conditions of an order with the countable chain condition are sorted by the relation `Cl`:
the condition `p`, attached to the ordinal `u`, has the sort `ξ` if `Cl u p ξ` holds. The relation
`Bd` gives bounds for the conditions. -/
structure IsSorted (N : Set ZFSet.{u}) [TransitiveModel N] (P R C : ZFSet.{u})
    (Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (Bd : ZFSet.{u} → ZFSet.{u} → Prop) :
    Prop where
  club_mem : C ∈ N
  club : IsClubIn N C
  definable_sort : Definable3 N Cl
  definable_bound : Definable2 N Bd
  exists_sort : ∀ u ∈ C, ∀ p ∈ P, ∃ ξ ∈ u, Cl u p ξ
  exists_bound : ∀ p ∈ P, ∃ β ∈ aleph1In N, Bd p β
  countable : ∀ A ∈ N, A ⊆ P → (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ Meet P R p q) → IsCountableIn N A
  link : ∀ ξ ∈ aleph1In N, ∃ m : ℕ, ∀ v p u q, IsChain P R Bd v p m →
    (∀ i < m, v i ∈ aleph1In N ∧ Cl (v i) (p i) ξ ∧ v i ∈ u ∧ ∃ β ∈ u, Bd (p i) β) → u ∈ C → q ∈ P →
      Cl u q ξ → ∃ i < m, Meet P R (p i) q

theorem definable_meet (hP : P ∈ N) (hR : R ∈ N) : Definable2 N (Meet P R) := by
  unfold Meet
  tvdef

/-- An unbounded family of conditions has a member which is compatible with unboundedly many. -/
private theorem IsSorted.exists_member (h : IsSorted N P R C Cl Bd) (hP : P ∈ N) (hR : R ∈ N)
    (hrefl : ∀ p ∈ P, ZFSet.pair p p ∈ R) (hI : I ∈ N) (hIs : I ⊆ aleph1In N)
    (hIu : ∀ α ∈ aleph1In N, ∃ v ∈ I, α ∈ v) (hg : g ∈ N) (hgf : ZFSet.IsFunc I P g)
    {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) :
    ∃ v ∈ I, β ∈ v ∧ ∀ α ∈ aleph1In N, ∃ u ∈ I, α ∈ u ∧ Meet P R (apply g v) (apply g u) := by
  have hO := aleph1In_mem (M := N)
  have hβN := trans hO hβ
  have hgF := isFunction_of_isFunc hgf
  have hga {v : ZFSet.{u}} (hv : v ∈ I) : ZFSet.pair v (apply g v) ∈ g :=
    pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hv)
  have hgP {v : ZFSet.{u}} (hv : v ∈ I) : apply g v ∈ P := apply_mem_codomain hgf hv
  have hM := definable_meet hP hR
  by_contra! hno
  let S (v u : ZFSet.{u}) : Prop := ∃ p ∈ P, ∃ q ∈ P, ZFSet.pair v p ∈ g ∧ ZFSet.pair u q ∈ g ∧
    Meet P R p q
  have hS : Definable2 N S := by
    unfold S
    tvdef [hM]
  have hSm {v u : ZFSet.{u}} (hv : v ∈ I) (hu : u ∈ I) :
      S v u ↔ Meet P R (apply g v) (apply g u) := by
    refine ⟨fun ⟨p, _, q, _, h₁, h₂, h₃⟩ ↦ ?_, fun h ↦
      ⟨_, hgP hv, _, hgP hu, hga hv, hga hu, h⟩⟩
    rwa [apply_eq_of_mem hgF h₁, apply_eq_of_mem hgF h₂]
  obtain ⟨D, hD, hDc, hDm⟩ := exists_club_closed (M := N) (R := fun v α ↦
    v ∈ I → β ∈ v → ∀ u ∈ I, α ∈ u → ¬ S v u) (by tvdef [hS]) fun v _ ↦ by
      by_cases hv : v ∈ I ∧ β ∈ v
      · obtain ⟨α, hα, h⟩ := hno v hv.1 hv.2
        exact ⟨α, hα, fun _ _ u hu hαu hS' ↦ h u hu hαu ((hSm hv.1 hu).mp hS')⟩
      · exact ⟨∅, zero_mem_aleph1, fun h h' ↦ (hv ⟨h, h'⟩).elim⟩
  -- the least members of the family above the members of the club
  let A := ZFSet.sep (fun u ↦ β ∈ u ∧ ∃ δ ∈ D, (δ = u ∨ δ ∈ u) ∧ ∀ v ∈ I, v ∈ u → v ∈ δ) I
  have hA : A ∈ N := sep_mem_of_definable (by tvdef) hI
  have hAI {u : ZFSet.{u}} (hu : u ∈ A) : u ∈ I := (ZFSet.mem_sep.mp hu).1
  have key {v u : ZFSet.{u}} (hv : v ∈ A) (hu : u ∈ A) (hvu : v ∈ u) :
      ¬ Meet P R (apply g v) (apply g u) := by
    obtain ⟨huI, -, δ, hδ, hδu, hδm⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨hvI, hβv, -⟩ := ZFSet.mem_sep.mp hv
    have huO := hIs huI
    obtain ⟨-, hcl⟩ := hDm δ hδ
    obtain ⟨γ, hγ, -, α, hα, h'⟩ := hcl v (hδm v hvI hvu)
    have hγu : γ ∈ u := hδu.elim (· ▸ hγ) fun h ↦ mem_aleph1In_trans huO hγ h
    exact (hSm hvI huI).not.mp (h' hvI hβv u huI (mem_aleph1In_trans huO hα hγu))
  have hne {v u : ZFSet.{u}} (hv : v ∈ A) (hu : u ∈ A) (hvu : v ≠ u) :
      ¬ Meet P R (apply g v) (apply g u) := by
    rcases lt_trichotomy_aleph1 (hIs (hAI hv)) (hIs (hAI hu)) with h' | h' | h'
    · exact key hv hu h'
    · exact (hvu h').elim
    · exact fun ⟨r, hr, h₁, h₂⟩ ↦ key hu hv h' ⟨r, hr, h₂, h₁⟩
  have hinj {v u : ZFSet.{u}} (hv : v ∈ A) (hu : u ∈ A) (he : apply g v = apply g u) : v = u := by
    by_contra hvu
    exact hne hv hu hvu ⟨_, hgP (hAI hv), hrefl _ (hgP (hAI hv)), he ▸ hrefl _ (hgP (hAI hv))⟩
  let B := ZFSet.sep (fun p ↦ ∃ v ∈ A, ZFSet.pair v p ∈ g) P
  have hB : B ∈ N := sep_mem_of_definable (by tvdef) hP
  have hBm {p : ZFSet.{u}} (hp : p ∈ B) : ∃ v ∈ A, apply g v = p :=
    let ⟨_, v, hv, h⟩ := ZFSet.mem_sep.mp hp
    ⟨v, hv, apply_eq_of_mem hgF h⟩
  have hBc : IsCountableIn N B := h.countable B hB ZFSet.sep_subset fun p hp q hq hpq ↦ by
    obtain ⟨v, hv, rfl⟩ := hBm hp
    obtain ⟨u, hu, rfl⟩ := hBm hq
    exact hne hv hu fun h ↦ hpq (h ▸ rfl)
  obtain ⟨α, hα, hαb⟩ := Forcing.exists_countable_bound hB hBc
    (R := fun p v ↦ v ∈ A ∧ ZFSet.pair v p ∈ g) (by tvdef) fun p hp ↦ by
      obtain ⟨-, v, hv, h⟩ := ZFSet.mem_sep.mp hp
      exact ⟨v, hIs (hAI hv), hv, h⟩
  obtain ⟨α', hα', hαα', hβα'⟩ := exists_mem_aleph1In_above hα hβ
  obtain ⟨δ, hδ, hαδ⟩ := hDc.2.1 α' hα'
  have hδO := hDc.1 hδ
  obtain ⟨u, ⟨huI, hδu⟩, hmin⟩ := ZFSet.mem_wf.has_min {u | u ∈ I ∧ δ ∈ u} (hIu δ hδO)
  have huO := hIs huI
  have hsmall {v : ZFSet.{u}} (hv : v ∈ I) (hvu : v ∈ u) : v = δ ∨ v ∈ δ := by
    rcases lt_trichotomy_aleph1 (hIs hv) hδO with h' | h' | h'
    · exact .inr h'
    · exact .inl h'
    · exact (hmin v ⟨hv, h'⟩ hvu).elim
  obtain ⟨w, hw, hαw⟩ : ∃ w ∈ A, α ∈ w := by
    by_cases hδI : δ ∈ I
    · exact ⟨δ, ZFSet.mem_sep.mpr ⟨hδI, mem_aleph1In_trans hδO hβα' hαδ, δ, hδ, .inl rfl,
        fun v _ h ↦ h⟩, mem_aleph1In_trans hδO hαα' hαδ⟩
    · refine ⟨u, ZFSet.mem_sep.mpr ⟨huI,
        mem_aleph1In_trans huO (mem_aleph1In_trans hδO hβα' hαδ) hδu,
        δ, hδ, .inr hδu, fun v hv hvu ↦ (hsmall hv hvu).resolve_left fun h ↦ hδI (h ▸ hv)⟩,
          mem_aleph1In_trans huO (mem_aleph1In_trans hδO hαα' hαδ) hδu⟩
  obtain ⟨v, hv, hvA, hvg⟩ := hαb (apply g w) (ZFSet.mem_sep.mpr
    ⟨hgP (hAI hw), w, hw, hga (hAI hw)⟩)
  obtain rfl := hinj hvA hw (apply_eq_of_mem hgF hvg)
  exact ZFSet.mem_asymm hv hαw

/-- An unbounded family of conditions contains chains of any finite length. -/
theorem IsSorted.exists_chain (h : IsSorted N P R C Cl Bd) (hP : P ∈ N) (hR : R ∈ N)
    (hrefl : ∀ p ∈ P, ZFSet.pair p p ∈ R) (hg : g ∈ N) (m : ℕ) {I J : ZFSet.{u}} (hI : I ∈ N)
    (hIs : I ⊆ aleph1In N) (hIu : ∀ α ∈ aleph1In N, ∃ v ∈ I, α ∈ v)
    (hgf : ZFSet.IsFunc J P g) (hIJ : I ⊆ J) {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) :
    ∃ v : ℕ → ZFSet.{u}, IsChain P R Bd v (fun i ↦ apply g (v i)) m ∧
      ∀ i < m, v i ∈ I ∧ β ∈ v i := by
  induction m generalizing I β with
  | zero => exact ⟨fun _ ↦ ∅, ⟨by simp, by simp, by simp, by simp⟩, by simp⟩
  | succ m ih =>
    have hO := aleph1In_mem (M := N)
    have hgF := isFunction_of_isFunc hgf
    have hga {v : ZFSet.{u}} (hv : v ∈ I) : ZFSet.pair v (apply g v) ∈ g :=
      pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hIJ hv)
    have hgP {v : ZFSet.{u}} (hv : v ∈ I) : apply g v ∈ P := apply_mem_codomain hgf (hIJ hv)
    have hM := definable_meet hP hR
    -- the restriction of the function
    have hg' : ZFSet.sep (fun z ↦ ∃ v ∈ I, ∃ p ∈ P, z = ZFSet.pair v p) g ∈ N :=
      sep_mem_of_definable (by tvdef) hg
    have hgm {v p : ZFSet.{u}} : ZFSet.pair v p ∈ ZFSet.sep (fun z ↦ ∃ v ∈ I, ∃ p ∈ P,
        z = ZFSet.pair v p) g ↔ v ∈ I ∧ ZFSet.pair v p ∈ g := by
      refine ZFSet.mem_sep.trans ⟨fun ⟨h₁, _, h₂, _, _, h₃⟩ ↦ ⟨(ZFSet.pair_inj.mp h₃).1 ▸ h₂, h₁⟩,
        fun ⟨h₁, h₂⟩ ↦ ⟨h₂, v, h₁, p, (ZFSet.pair_mem_prod.mp (hgf.1 h₂)).2, rfl⟩⟩
    have hgf' : ZFSet.IsFunc I P (ZFSet.sep (fun z ↦ ∃ v ∈ I, ∃ p ∈ P, z = ZFSet.pair v p) g) := by
      refine ⟨fun z hz ↦ ?_, fun v hv ↦ ⟨_, hgm.mpr ⟨hv, hga hv⟩, fun p hp ↦
        (apply_eq_of_mem hgF (hgm.mp hp).2).symm⟩⟩
      obtain ⟨-, v, hv, p, hp, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hv, hp⟩
    have hap {v : ZFSet.{u}} (hv : v ∈ I) : apply (ZFSet.sep (fun z ↦ ∃ v ∈ I, ∃ p ∈ P,
        z = ZFSet.pair v p) g) v = apply g v :=
      apply_eq_of_mem (isFunction_of_isFunc hgf') (hgm.mpr ⟨hv, hga hv⟩)
    obtain ⟨v₀, hv₀, hβv, hu⟩ := h.exists_member hP hR hrefl hI hIs hIu hg' hgf' hβ
    have hp₀ := hgP hv₀
    have hpN := trans hP hp₀
    obtain ⟨b, hb, hbd⟩ := h.exists_bound _ hp₀
    obtain ⟨γ, hγ, hbγ, hvγ⟩ := exists_mem_aleph1In_above hb (hIs hv₀)
    let I' := ZFSet.sep (fun u ↦ ∃ q ∈ P, ZFSet.pair u q ∈ g ∧ Meet P R (apply g v₀) q) I
    have hI' : I' ∈ N := sep_mem_of_definable (by
      generalize apply g v₀ = p₀ at *
      tvdef [hM]) hI
    obtain ⟨v, hv, hvI⟩ := ih (I := I') (β := γ) hI' (fun z hz ↦ hIs (ZFSet.mem_sep.mp hz).1)
      (fun α hα ↦ by
        obtain ⟨u, huI, hαu, hm⟩ := hu α hα
        rw [hap hv₀, hap huI] at hm
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huI, _, hgP huI, hga huI, hm⟩, hαu⟩)
      (fun z hz ↦ hIJ (ZFSet.mem_sep.mp hz).1) hγ
    have hvI' {i : ℕ} (hi : i < m) : v i ∈ I ∧ γ ∈ v i ∧ Meet P R (apply g v₀) (apply g (v i)) := by
      obtain ⟨h₁, h₂⟩ := hvI i hi
      obtain ⟨h₁, q, -, h₃, h₄⟩ := ZFSet.mem_sep.mp h₁
      exact ⟨h₁, h₂, apply_eq_of_mem hgF h₃ ▸ h₄⟩
    refine ⟨fun | 0 => v₀ | i + 1 => v i, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · rintro (_ | i) hi
      exacts [hp₀, hv.mem i (by lia)]
    · rintro (_ | i) (_ | j) hij hj
      · lia
      · obtain ⟨h₁, h₂, -⟩ := hvI' (i := j) (by lia)
        exact mem_aleph1In_trans (hIs h₁) hvγ h₂
      · lia
      · exact hv.lt i j (by lia) (by lia)
    · rintro (_ | i) (_ | j) hij hj
      · lia
      · obtain ⟨h₁, h₂, -⟩ := hvI' (i := j) (by lia)
        exact ⟨b, mem_aleph1In_trans (hIs h₁) hbγ h₂, hbd⟩
      · lia
      · exact hv.bound i j (by lia) (by lia)
    · rintro (_ | i) (_ | j) hij hj
      · lia
      · exact (hvI' (i := j) (by lia)).2.2
      · lia
      · exact hv.meet i j (by lia) (by lia)
    · rintro (_ | i) hi
      · exact ⟨hv₀, hβv⟩
      · obtain ⟨h₁, h₂, -⟩ := hvI' (i := i) (by lia)
        exact ⟨h₁, mem_aleph1In_trans (hIs h₁) (mem_aleph1In_trans hγ hβv hvγ) h₂⟩

end TopologyByExample.Forcing.Sorted
