/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.PartitionForcing.Poset
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Two kinds of families of finite sets

Consider families of finite sets of countable ordinals of two kinds. The members of a family of the
first kind are subsets of one countable ordinal, and there are members outside any finitely many
sets of a system of neighbourhoods. A family of the second kind has members disjoint from any given
countable ordinal. A system is full if all late points are limits of the families of both kinds. In
the ground model this holds also for families given by a property of finite sets, without a bound
for their sizes.

So a poset keeps full systems if it settles the families of both kinds. This is convenient for
posets of trees, where one replaces the members of the family decided at the nodes of a level by
their union, whose size is not bounded in advance.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit PartitionForcing TreePoset

section Kinds

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- The tests for families: finite sets of indices of the system, or countable ordinals. -/
@[expose] noncomputable def tests (i : Bool) : ZFSet.{u} := cond i (codes V) (aleph1In V)

/-- The finite set `F` passes the test `t`. -/
@[expose] def Shuns (T : ZFSet.{u}) (i : Bool) (t F : ZFSet.{u}) : Prop :=
  cond i (Miss V T t F) (∀ x ∈ F, x ∉ t)

/-- The members of a family of the first kind are subsets of one countable ordinal. -/
@[expose] def IsKind (i : Bool) (A : ZFSet.{u}) : Prop :=
  i = true → ∃ β ∈ aleph1In V, ∀ F ∈ A, F ⊆ β

/-- Below each condition some condition puts a member into the family which passes a given test. -/
@[expose] def FarFam (T : ZFSet.{u}) (i : Bool) (Q : ForcingPoset V) (A D : ZFSet.{u}) : Prop :=
  ∀ r ∈ Q.P, ∀ t ∈ tests V i, ∃ s ∈ Q.P, Q.Le s r ∧ ∃ F ∈ A, Shuns V T i t F ∧
    ZFSet.pair s F ∈ D

end Kinds

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T Y A B D K a b n θ : ZFSet.{u}} {i : Bool}

theorem tests_mem : tests V i ∈ V := by
  cases i
  exacts [aleph1In_mem, codes_mem]

theorem definable_shuns (hT : T ∈ V) : Definable2 V (Shuns V T i) := by
  cases i
  · exact .of_iff (P := fun ρ ↦ ∀ x ∈ ρ 1, x ∉ ρ 0) (by zfdef) fun _ _ ↦ Iff.rfl
  · exact definable_miss hT

theorem IsKind.mono (h : IsKind V i A) (hB : B ⊆ A) : IsKind V i B := fun hi ↦
  let ⟨β, hβ, h⟩ := h hi
  ⟨β, hβ, fun F hF ↦ h F (hB hF)⟩

/-- Sets which pass a suitable test miss given finitely many sets of the system. -/
theorem IsDenseSystemIn.exists_test (h : IsDenseSystemIn V T) {c : ZFSet.{u}} (hc : c ∈ codes V) :
    ∃ t ∈ tests V i, ∀ F, Shuns V T i t F → Miss V T c F := by
  cases i
  · obtain ⟨β, hβ, hb⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hc
    exact ⟨β, hβ, fun F hF x hx hcx ↦ hF x hx (hb x hcx)⟩
  · exact ⟨c, hc, fun F hF ↦ hF⟩

/-- **Limits of families given by a property.** If some finite sets with a property pass each test,
then all late points are limits of the sets with the property. -/
theorem IsFullIn.exists_bound_tests (hf : IsFullIn V T) (h : IsDenseSystemIn V T)
    {P : ZFSet.{u} → Prop} (hP : Definable1 V P)
    (hi : i = true → ∃ β ∈ aleph1In V, ∀ F ∈ finSets V, P F → F ⊆ β)
    (hu : ∀ t ∈ tests V i, ∃ F ∈ finSets V, P F ∧ Shuns V T i t F) :
    ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ F ∈ finSets V,
      P F ∧ Near T a n F := by
  have hS := finSets_mem (N := V)
  have hω := omega_mem (M := V)
  suffices ∃ Y ∈ V, Y ⊆ finSets V ∧ (∀ F ∈ Y, P F) ∧ Small V Y ∧ Unbdd V T Y by
    obtain ⟨Y, hY, hYs, hYP, hYm, hYu⟩ := this
    obtain ⟨β, hβ, hl⟩ := hf Y hY hYs hYm hYu
    refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
    obtain ⟨F, hF, hFa⟩ := hl a ha hβa n hn
    exact ⟨F, hYs hF, hYP F hF, hFa⟩
  cases i
  · -- some size occurs for all tests
    obtain ⟨r, hr⟩ : ∃ r : ℕ, ∀ t ∈ aleph1In V, ∃ F ∈ finSets V, P F ∧
        HasInjectionIn V F (zfNat r) ∧ ∀ x ∈ F, x ∉ t := by
      by_contra! hno
      obtain ⟨γ, hγ, hb⟩ := exists_countable_bound (N := V) hω isCountableIn_omega
        (R := fun r γ ↦ ∀ F ∈ finSets V, P F → HasInjectionIn V F r → ∃ x ∈ F, x ∈ γ)
        (by unfold HasInjectionIn IsInjection; zfdef [hP]) fun r hr ↦ by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
          exact hno r
      obtain ⟨F, hF, hPF, hFγ⟩ := hu γ hγ
      obtain ⟨r, hr⟩ := (mem_finSets.mp hF).2.exists_encard_eq_coe
      have hrV := trans hω (zfNat_mem_omega.{u} r)
      obtain ⟨β, hβ, h'⟩ := hb _ (zfNat_mem_omega r)
      obtain ⟨x, hx, hxβ⟩ := h' F hF hPF ((hasInjectionIn_iff_size (trans hS hF) hrV
        (size_zfNat r ▸ ENat.natCast_ne_top r)).mpr (by
          rw [size_zfNat, size, hr]))
      exact hFγ x hx ((isOrdinal_aleph1In.mem hγ).isTransitive.mem_trans hxβ hβ)
    have hrV := trans hω (zfNat_mem_omega.{u} r)
    refine ⟨ZFSet.sep (fun F ↦ P F ∧ HasInjectionIn V F (zfNat r)) (finSets V),
      sep_mem_of_definable (by unfold HasInjectionIn IsInjection; zfdef [hP]) hS,
      ZFSet.sep_subset, fun F hF ↦ (ZFSet.mem_sep.mp hF).2.1, .inr ⟨r, fun F hF ↦ ?_⟩,
      fun c hc ↦ ?_⟩
    · obtain ⟨hF, -, h'⟩ := ZFSet.mem_sep.mp hF
      have := (hasInjectionIn_iff_size (trans hS hF) hrV
        (size_zfNat r ▸ ENat.natCast_ne_top r)).mp h'
      rwa [size_zfNat, size] at this
    · obtain ⟨t, ht, h'⟩ := h.exists_test (i := false) hc
      obtain ⟨F, hF, hPF, hr, hFt⟩ := hr t ht
      exact ⟨F, ZFSet.mem_sep.mpr ⟨hF, hPF, hr⟩, h' F hFt⟩
  · obtain ⟨β, hβ, hb⟩ := hi rfl
    refine ⟨ZFSet.sep P (finSets V), sep_mem_of_definable hP hS, ZFSet.sep_subset,
      fun F hF ↦ (ZFSet.mem_sep.mp hF).2, .inl ⟨β, hβ, fun F hF ↦ ?_⟩, fun c hc ↦ ?_⟩
    · exact hb F (ZFSet.sep_subset hF) (ZFSet.mem_sep.mp hF).2
    · obtain ⟨F, hF, hPF, hFc⟩ := hu c hc
      exact ⟨F, ZFSet.mem_sep.mpr ⟨hF, hPF⟩, hFc⟩

/-- The members of a family are subsets of one set, which is a countable ordinal for families of the
first kind. -/
theorem IsKind.exists_superset (h : IsKind V i A) (hA : A ⊆ finSets V) :
    ∃ W ⊆ aleph1In V, W ∈ V ∧ (i = true → W ∈ aleph1In V) ∧ ∀ F ∈ A, F ⊆ W := by
  cases i
  · exact ⟨_, fun _ h ↦ h, aleph1In_mem, fun h ↦ (Bool.false_ne_true h).elim,
      fun F hF ↦ (mem_finSets.mp (hA hF)).1⟩
  · obtain ⟨β, hβ, hb⟩ := h rfl
    exact ⟨β, isOrdinal_aleph1In.isTransitive _ hβ, trans aleph1In_mem hβ, fun _ ↦ hβ, hb⟩

/-- A set all of whose elements lie in sets which pass a test passes the test. -/
theorem shuns_of_forall {t G : ZFSet.{u}} (h : ∀ x ∈ G, ∃ F, x ∈ F ∧ Shuns V T i t F) :
    Shuns V T i t G := by
  cases i
  all_goals
    intro x hx
    obtain ⟨F, hxF, hF⟩ := h x hx
    exact hF x hxF

/-- **Common bounds for all levels.** If for all late levels some finite sets with a property pass
each test, then all late points are limits of the sets with the property for all late levels. -/
theorem IsFullIn.exists_bound_levels (hf : IsFullIn V T) (h : IsDenseSystemIn V T) (hT : T ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) {W : ZFSet.{u}}
    (hW : i = true → W ∈ aleph1In V) (hRW : ∀ l G, R l G → G ⊆ W) {l₀ : ℕ}
    (hu : ∀ l ≥ l₀, ∀ t ∈ tests V i, ∃ G ∈ finSets V, R (zfNat l) G ∧ Shuns V T i t G) :
    ∃ β ∈ aleph1In V, ∀ l ≥ l₀, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u},
      ∃ G ∈ finSets V, R (zfNat l) G ∧ Near T a n G := by
  have hω := omega_mem (M := V)
  have hS := finSets_mem (N := V)
  have hn := definable_near hT
  have hW1 := aleph1In_mem (M := V)
  have hl₀ : zfNat.{u} l₀ ∈ V := trans hω (zfNat_mem_omega l₀)
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound (N := V) hω isCountableIn_omega
    (R := fun l γ ↦ zfNat l₀ ⊆ l → ∀ a ∈ aleph1In V, γ ∈ a → ∀ n ∈ ZFSet.omega.{u},
      ∃ G ∈ finSets V, R l G ∧ Near T a n G) (by zfdef [hR, hn]) fun l hl ↦ by
        obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
        by_cases hll : l₀ ≤ l
        · have hP : Definable1 V (R (zfNat l)) := hR.spec (trans hω hl)
          obtain ⟨β, hβ, hb⟩ := hf.exists_bound_tests h (i := i) hP
            (fun hi ↦ ⟨W, hW hi, fun F _ hF ↦ hRW _ F hF⟩) (hu l hll)
          exact ⟨β, hβ, fun _ ↦ hb⟩
        · exact ⟨_, omega_mem_aleph1In, fun h ↦ (hll (zfNat_subset_iff.mp h)).elim⟩
  refine ⟨β, hβ, fun l hl a ha hβa n hn ↦ ?_⟩
  obtain ⟨γ, hγ, hb⟩ := hb _ (zfNat_mem_omega l)
  exact hb (zfNat_subset_iff.mpr hl) a ha
    ((isOrdinal_aleph1In.mem ha).isTransitive.mem_trans hγ hβa) n hn

/-- **Targets in a submodel.** Every neighbourhood of a point outside a countable elementary
submodel contains a neighbourhood of a late point of the submodel. -/
theorem IsDenseSystemIn.exists_target (h : IsDenseSystemIn V T) (hK : Model V θ K) (hT : T ∈ K)
    (hb : b ∈ K) (hb1 : b ∈ aleph1In V) (ha : a ∈ aleph1In V) (haK : a ∉ Model.height V K)
    (hn : n ∈ ZFSet.omega.{u}) : ∃ x ∈ K, x ∈ aleph1In V ∧ b ∈ x ∧ ∃ m ∈ ZFSet.omega.{u},
      ∀ y, Nb T x m y → Nb T a n y := by
  have hWo := isOrdinal_aleph1In (M := V)
  let Z := ZFSet.sep (fun x ↦ b ∈ x) (aleph1In V)
  have hZ : Z ∈ K := hK.sep (hK.aleph1 hT) (PureDelta0.mem 1 0) [b] (by simp [hb]) fun _ _ ↦ Iff.rfl
  have hs {c : ZFSet.{u}} (hc : c ∈ aleph1In V) : insert c c ∈ aleph1In V :=
    isLimitOrdinal_aleph1In.2.2 c hc
  have hZc : ¬ IsCountableIn V Z := not_isCountableIn_of_unbounded (hK.trans hZ) ZFSet.sep_subset
    fun c hc ↦ by
      rcases (hWo.mem hc).mem_trichotomous (hWo.mem hb1) with h' | h' | h'
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hs hb1, ZFSet.mem_insert _ _⟩, ZFSet.mem_insert_of_mem _ h'⟩
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hs hb1, ZFSet.mem_insert _ _⟩, h' ▸ ZFSet.mem_insert _ _⟩
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hs hc, ZFSet.mem_insert_of_mem _ h'⟩, ZFSet.mem_insert _ _⟩
  obtain ⟨x, hx, hxK, hax⟩ := h.reflect hK hT hZ ZFSet.sep_subset hZc ha haK hn
  obtain ⟨hx, hbx⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := h.exists_nb_subset hax
  exact ⟨x, hxK, hx, hbx, _, zfNat_mem_omega m, hm⟩

/-- **Two kinds suffice.** A system is full if all late points are limits of each family in the
model which has members passing all tests of one kind. -/
theorem isFullIn_of_tests (hT : T ∈ V) (h : ∀ i, ∀ Y ∈ V, Y ⊆ finSets V → IsKind V i Y →
    (∀ t ∈ tests V i, ∃ F ∈ Y, Shuns V T i t F) → HasLimits V T Y) : IsFullIn V T := by
  intro Y hY hYs _ hYu
  have hS := finSets_mem (N := V)
  have hW := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [Y, T] (by simp [hY, hT])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hYK, hTK⟩ := hk
  have hWK := hK.aleph1 hTK
  have hKV := hK.elem.1
  have hδ := hK.height_mem
  have hδV := trans hW hδ
  let S (E : ZFSet.{u}) : Prop := ∀ ξ ∈ aleph1In V, ∃ G ∈ Y, E ⊆ G ∧ ∀ x ∈ G, x ∈ E ∨ x ∉ ξ
  -- the parts of the members below the height of the submodel
  have hcut {F : ZFSet.{u}} (hF : F ∈ Y) : S (F ∩ Model.height V K) := by
    have hFf := mem_finSets.mp (hYs hF)
    have hE : F ∩ Model.height V K ∈ K := hK.finite_mem hTK
      (hFf.2.subset fun x hx ↦ (ZFSet.mem_inter.mp hx).1)
      fun x hx ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hx).2).1
    by_contra hno
    simp only [S] at hno
    push Not at hno
    obtain ⟨ξ, hξK, hξ, h'⟩ := hK.witness hWK (P := fun ξ ↦ ∀ G ∈ Y, F ∩ Model.height V K ⊆ G →
        ∃ x ∈ G, x ∉ F ∩ Model.height V K ∧ x ∈ ξ)
      (.ball 1 ((PureDelta0.subset 3 0).imp (.bex 0 ((PureDelta0.mem 0 4).not.and
        (PureDelta0.mem 0 2)))))
      [Y, F ∩ Model.height V K] (by simp [hYK, hE]) (fun _ _ ↦ Iff.rfl) hno
    obtain ⟨x, hx, hxE, hxξ⟩ := h' F hF fun x hx ↦ (ZFSet.mem_inter.mp hx).1
    exact hxE (ZFSet.mem_inter.mpr ⟨hx, (isOrdinal_aleph1In.mem hδ).isTransitive.mem_trans hxξ
      (mem_height hξK hξ)⟩)
  let 𝓔 := ZFSet.sep (fun E ↦ E ⊆ Model.height V K ∧ S E) (finSets V)
  have h𝓔 : 𝓔 ∈ V := sep_mem_of_definable (by zfdef) hS
  have h𝓔c : IsCountableIn V 𝓔 := isCountableIn_of_subset h𝓔 hKV (fun E hE ↦ by
    obtain ⟨hE, hEδ, -⟩ := ZFSet.mem_sep.mp hE
    exact hK.finite_mem hTK (mem_finSets.mp hE).2 fun x hx ↦
      (ZFSet.mem_inter.mp (hEδ hx)).1) hK.elem.2.1
  obtain ⟨β, hβ, hl⟩ := h true 𝓔 h𝓔 ZFSet.sep_subset
    (fun _ ↦ ⟨_, hδ, fun F hF ↦ (ZFSet.mem_sep.mp hF).2.1⟩) fun c hc ↦ by
      obtain ⟨F, hF, hcF⟩ := hYu c hc
      have hFf := mem_finSets.mp (hYs hF)
      have hs : F ∩ Model.height V K ⊆ F := fun x hx ↦ (ZFSet.mem_inter.mp hx).1
      exact ⟨_, ZFSet.mem_sep.mpr ⟨mem_finSets.mpr ⟨fun x hx ↦ hFf.1 (hs hx),
        hFf.2.subset fun x hx ↦ hs hx⟩, fun x hx ↦ (ZFSet.mem_inter.mp hx).2, hcut hF⟩,
          fun x hx ↦ hcF x (hs hx)⟩
  -- the late parts of the members with a given early part
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound (N := V) h𝓔 h𝓔c
    (R := fun E γ ↦ ∀ a ∈ aleph1In V, γ ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ G ∈ Y, E ⊆ G ∧
      ∀ x ∈ G, x ∈ E ∨ Nb T a n x) (by
        have hn : Definable3 V (Nb T) := ((delta0_nb 3 0 1 2).toDefinable3 (M := V) [T]
          (by simp [hT])).of_iff fun _ _ ↦ Iff.rfl
        zfdef [hn]) fun E hE ↦ by
      obtain ⟨-, -, hE⟩ := ZFSet.mem_sep.mp hE
      have hEV := trans h𝓔 ‹E ∈ 𝓔›
      obtain ⟨γ, hγ, hl⟩ := h false (ZFSet.sep (fun F ↦ ∃ G ∈ Y, E ⊆ G ∧ ∀ x ∈ G, x ∈ E ∨ x ∈ F)
        (finSets V)) (sep_mem_of_definable (by zfdef) hS) ZFSet.sep_subset
        (fun h ↦ (Bool.false_ne_true h).elim) fun ξ hξ ↦ by
          obtain ⟨G, hG, hEG, hx⟩ := hE ξ hξ
          have hGf := mem_finSets.mp (hYs hG)
          refine ⟨ZFSet.sep (· ∉ E) G, ZFSet.mem_sep.mpr ⟨mem_finSets.mpr
            ⟨fun x hx ↦ hGf.1 (ZFSet.sep_subset hx), hGf.2.subset fun x hx ↦ ZFSet.sep_subset hx⟩,
            G, hG, hEG, fun x hx ↦ ?_⟩, fun x hxG ↦ ?_⟩
          · by_cases hxE : x ∈ E
            exacts [.inl hxE, .inr (ZFSet.mem_sep.mpr ⟨hx, hxE⟩)]
          · obtain ⟨hxG, hxE⟩ := ZFSet.mem_sep.mp hxG
            exact (hx x hxG).resolve_left hxE
      refine ⟨γ, hγ, fun a ha hγa n hn ↦ ?_⟩
      obtain ⟨F, hF, hFa⟩ := hl a ha hγa n hn
      obtain ⟨-, G, hG, hEG, hx⟩ := ZFSet.mem_sep.mp hF
      exact ⟨G, hG, hEG, fun x hxG ↦ (hx x hxG).imp_right (hFa x)⟩
  obtain ⟨α, hα, hlt⟩ := exists_finite_bound (N := V) (F := {β, γ}) (by simp) (by simp [hβ, hγ])
  refine ⟨α, hα, fun a ha hαa n hn ↦ ?_⟩
  have hao := (isOrdinal_aleph1In.mem ha).isTransitive
  obtain ⟨E, hE, hEa⟩ := hl a ha (hao.mem_trans (hlt β (by simp)) hαa) n hn
  obtain ⟨γ', hγ', h'⟩ := hb E hE
  have hαo := (isOrdinal_aleph1In.mem hα).isTransitive
  obtain ⟨G, hG, -, hx⟩ := h' a ha
    (hao.mem_trans (hαo.mem_trans hγ' (hlt γ (by simp))) hαa) n hn
  exact ⟨G, hG, fun x hxG ↦ (hx x hxG).elim (hEa x) id⟩

section Extend

variable {M : CTM.{u}} {T : ZFSet.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- **Criterion.** A poset keeps full systems if all families of both kinds which have members
passing all tests, below all conditions, can be settled. -/
theorem isFullIn_extend_of_tests (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ i, ∀ A ∈ M.carrier, A ⊆ finSets M.carrier → IsKind M.carrier i A →
      ∀ D, IsFamily P A D → FarFam M.carrier T i P A D → ∀ p ∈ P.P,
        ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, SettledFam T P A D q β) :
    IsFullIn (M.extend P hG).carrier T := by
  have hMG : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hPM := P.P_mem
  have hW := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hS := finSets_mem (N := M.carrier)
  have hle := definable_le P
  refine isFullIn_of_tests (hMG hT) fun i Y hY hYs hYi hu ↦ ?_
  have ht1 : tests (M.extend P hG).carrier i = tests M.carrier i := by
    cases i
    exacts [h1, codes_congr h1]
  have hsh {t F : ZFSet.{u}} : Shuns (M.extend P hG).carrier T i t F ↔ Shuns M.carrier T i t F := by
    cases i
    exacts [Iff.rfl, miss_congr h1]
  rw [ht1] at hu
  simp only [hsh] at hu
  rw [finSets_congr h1] at hYs
  -- a set of the ground model which contains the family
  obtain ⟨A, hA, hAs, hAi, hYA⟩ : ∃ A ∈ M.carrier, A ⊆ finSets M.carrier ∧ IsKind M.carrier i A ∧
      Y ⊆ A := by
    cases i
    · exact ⟨_, hS, fun _ h ↦ h, fun h ↦ (Bool.false_ne_true h).elim, hYs⟩
    · obtain ⟨β, hβ, hb⟩ := hYi rfl
      rw [h1] at hβ
      have hβM := trans hW hβ
      exact ⟨ZFSet.sep (fun F ↦ F ⊆ β) (finSets M.carrier), sep_mem_of_definable (by zfdef) hS,
        ZFSet.sep_subset, fun _ ↦ ⟨β, hβ, fun F hF ↦ (ZFSet.mem_sep.mp hF).2⟩,
        fun F hF ↦ ZFSet.mem_sep.mpr ⟨hYs hF, hb F hF⟩⟩
  obtain ⟨D, hD, hDY⟩ := exists_isFamily hA hG hY hYA
  have hDm := hD.mem
  have hte := tests_mem (V := M.carrier) (i := i)
  have hm := definable_shuns (i := i) hT
  -- some condition forces that all tests are passed
  obtain ⟨p, hp, hl⟩ : ∃ p ∈ G, ∀ r ∈ P.P, P.Le r p → ∀ t ∈ tests M.carrier i, ∃ s ∈ P.P,
      P.Le s r ∧ ∃ F ∈ A, Shuns M.carrier T i t F ∧ ZFSet.pair s F ∈ D := by
    obtain ⟨p, hp, h' | h', -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun p ↦ (∃ t ∈ tests M.carrier i, ∀ s ∈ P.P, P.Le s p → ∀ F ∈ A,
        Shuns M.carrier T i t F → ZFSet.pair s F ∉ D) ∨ ∀ r ∈ P.P, P.Le r p →
          ∀ t ∈ tests M.carrier i, ∃ s ∈ P.P, P.Le s r ∧ ∃ F ∈ A, Shuns M.carrier T i t F ∧
            ZFSet.pair s F ∈ D) (by zfdef [hle, hm]) fun q hq _ ↦ by
          by_cases hl : ∀ r ∈ P.P, P.Le r q → ∀ t ∈ tests M.carrier i, ∃ s ∈ P.P, P.Le s r ∧
              ∃ F ∈ A, Shuns M.carrier T i t F ∧ ZFSet.pair s F ∈ D
          · exact ⟨q, hq, .refl hq, .inr hl⟩
          · push Not at hl
            obtain ⟨r, hr, hrq, c, hc, h⟩ := hl
            exact ⟨r, hr, hrq, .inl ⟨c, hc, h⟩⟩
    · obtain ⟨c, hc, h'⟩ := h'
      obtain ⟨F, hF, hcF⟩ := hu c hc
      obtain ⟨r, hr, hrF⟩ := (hDY F).mp hF
      obtain ⟨s, hs, hsp, hsr⟩ := hG.directed hp hr
      exact (h' s (hG.subset hs) hsp F (hYA hF) hcF (hD.down hrF hsr)).elim
    · exact ⟨p, hp, h'⟩
  have hpP := hG.subset hp
  have hpM := trans hPM hpP
  -- conditions incompatible with `p` put all members into the family
  let D' := ZFSet.pairSep (fun s F ↦ ZFSet.pair s F ∈ D ∨ ¬ ∃ t ∈ P.P, P.Le t s ∧ P.Le t p) P.P A
  have hD' : IsFamily P A D' := by
    refine ⟨pairSep_mem (by zfdef [hle]) hPM hA, fun z hz ↦ ?_, fun {s t F} hs hts ↦ ?_⟩
    · obtain ⟨s, hs, F, hF, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩
    · obtain ⟨-, hF, h⟩ := pair_mem_sep.mp hs
      exact pair_mem_sep.mpr ⟨hts.mem_left, hF, h.imp (hD.down · hts)
        fun h ⟨r, hr, hrt, hrp⟩ ↦ h ⟨r, hr, hrt.trans hts, hrp⟩⟩
  have hF' : FarFam M.carrier T i P A D' := fun r hr t ht ↦ by
    by_cases hrp : ∃ s ∈ P.P, P.Le s r ∧ P.Le s p
    · obtain ⟨s, hs, hsr, hsp⟩ := hrp
      obtain ⟨s', hs', hss, F, hF, hcF, h⟩ := hl s hs hsp t ht
      exact ⟨s', hs', hss.trans hsr, F, hF, hcF, pair_mem_sep.mpr ⟨hs', hF, .inl h⟩⟩
    · obtain ⟨-, -, -, F, hF, hcF, -⟩ := hl p hpP (.refl hpP) t ht
      exact ⟨r, hr, .refl hr, F, hF, hcF, pair_mem_sep.mpr ⟨hr, hF, .inr hrp⟩⟩
  have hnb := definable_near hT
  obtain ⟨q, hq, ⟨β, hβ, hset⟩, hqp⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ β ∈ aleph1In M.carrier, SettledFam T P A D' q β)
    (by have := hD'.mem; unfold SettledFam; zfdef [hle, hnb]) fun r hr hrp ↦ by
      obtain ⟨q, hq, β, hβ, h⟩ := h i A hA hAs hAi D' hD' hF' r hr
      exact ⟨q, hq.mem_left, hq, β, hβ, h⟩
  rw [hasLimits_congr h1]
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  have haM := trans hW ha
  have hnM : n ∈ M.carrier := trans hω hn
  obtain ⟨s, hs, ⟨F, hF, hFa, hsF⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun s ↦ ∃ F ∈ A, Near T a n F ∧ ZFSet.pair s F ∈ D') (by
      have := hD'.mem; zfdef [hnb]) fun r hr hrq ↦ hset a ha hβa n hn r hr hrq
  refine ⟨F, ?_, hFa⟩
  rcases (pair_mem_sep.mp hsF).2.2 with h' | h'
  · exact (hDY F).mpr ⟨s, hs, h'⟩
  · obtain ⟨t, ht, hts, htp⟩ := hG.directed hs hp
    exact (h' ⟨t, hG.subset ht, hts, htp⟩).elim

end Extend

end TopologyByExample.Forcing.SubOstaszewski
