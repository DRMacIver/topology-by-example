/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.IndependentSplitting.LaverPrikry
import TopologyByExample.Forcing.HechlerIteration.Step

/-!
# Dense sets of Hechler forcing and functions outside the model

Let `D` be a dense set of Hechler conditions in a model `N`, and let `f` be a function on the finite
sequences which need not belong to `N`. Below each condition of `N` there is a condition in `D`
whose new values are also at least the values of `f`. This is well known; the proof uses the rank
of finite sequences, computed in `N`.

* `Hechler.Fits`: the values of a sequence after an initial segment are at least those of a
  function.
* `Hechler.exists_fitting`: the statement above.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

/-- The sequence `h` extends `t`, and each value after an initial segment `u` which contains `t` is
at least `f u`. -/
@[expose] def Fits (h t : ZFSet.{u}) (f : ZFSet.{u} → ZFSet.{u}) : Prop :=
  t ⊆ h ∧ ∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u → snoc u k ⊆ h → f u ⊆ k

/-- The order in terms of `Fits`. -/
theorem hLe_iff {s φ t ψ : ZFSet.{u}} : HLe s φ t ψ ↔
    Fits s t (apply ψ) ∧ ∀ u ∈ FS.{u}, apply ψ u ⊆ apply φ u :=
  ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨⟨h1, h3⟩, h2⟩, fun ⟨⟨h1, h3⟩, h2⟩ ↦ ⟨h1, h2, h3⟩⟩

/-- Smaller functions are easier to fit. -/
theorem Fits.mono {h t : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}} (hf : Fits h t f)
    (hg : ∀ u ∈ FS.{u}, g u ⊆ f u) : Fits h t g :=
  ⟨hf.1, fun u hu k hk h1 h2 ↦ (hg u hu).trans (hf.2 u hu k hk h1 h2)⟩

/-- One may first extend by one value and then fit the function. -/
theorem Fits.of_snoc {h t k : ZFSet.{u}} {f : ZFSet.{u} → ZFSet.{u}} (hh : h ∈ FS.{u})
    (ht : t ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u}) (hfk : f t ⊆ k) (hf : Fits h (snoc t k) f) :
    Fits h t f := by
  refine ⟨(subset_snoc _ _).trans hf.1, fun u hu j hj h1 h2 ↦ ?_⟩
  have hs := snoc_mem_finSeqs ht hk
  have hs' := snoc_mem_finSeqs hu hj
  rcases finSeqs_prefix_linear hs hs' hh hf.1 h2 with h3 | h3
  · rcases (subset_snoc_iff hs hu hj).mp h3 with h3 | h3
    · obtain rfl := snoc_left_inj ht hu hk hj h3
      exact snoc_inj ht hk hj h3 ▸ hfk
    · exact hf.2 u hu j hj h3 h2
  · rcases (subset_snoc_iff hs' ht hk).mp h3 with h3 | h3
    · obtain rfl := snoc_left_inj hu ht hj hk h3
      exact snoc_inj hu hj hk h3 ▸ hfk
    · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨j, h1 (h3 (mem_snoc.mpr (Or.inl rfl)))⟩)).elim

/-- A sequence fits every function after itself. -/
theorem Fits.refl {t : ZFSet.{u}} {f : ZFSet.{u} → ZFSet.{u}} : Fits t t f :=
  ⟨fun _ h ↦ h, fun _ _ j _ h1 h2 ↦
    (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨j, h1 (h2 (mem_snoc.mpr (Or.inl rfl)))⟩)).elim⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem snoc_mem_model {s k : ZFSet.{u}} (hs : s ∈ N) (hk : k ∈ N) : snoc s k ∈ N :=
  insert_mem (pair_mem (dom_mem hs) hk) hs

private theorem definable_snoc : Definable3 N fun y s k ↦ y = snoc s k :=
  ((PureDelta0.isSnoc.{u} 1 2 0).toDefinable3 (M := N) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl

/-- The pairs `(u, a)` in `r` satisfy the recursive clause for the rank `a` of `u`: the sequence `u`
is in `T`, or infinitely many of its extensions by one value have a smaller rank. -/
private def Ranked (N : Set ZFSet.{u}) [TransitiveModel N] (T r : ZFSet.{u}) : Prop :=
  ∀ p ∈ r, ∃ u ∈ FS.{u}, ∃ a ∈ aleph1In N, p = ZFSet.pair u a ∧ (u ∈ T ∨
    ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ∃ b ∈ a, ZFSet.pair (snoc u k) b ∈ r)

/-- There is a set of pairs in the model which satisfies the clause, such that no sequence outside
its domain is in `T`, and each of them has only finitely many extensions by one value in the
domain. -/
private theorem exists_ranked {T : ZFSet.{u}} (hT : T ∈ N) : ∃ r ∈ N, Ranked N T r ∧
    ∀ u ∈ FS.{u}, u ∉ dom r → u ∉ T ∧
      ∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → snoc u k ∉ dom r := by
  have hF : FS.{u} ∈ N := FS_mem
  have h1 := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hp := prod_mem hF h1
  have hsn := definable_snoc (N := N)
  let C := ZFSet.sep (Ranked N T) (powersetIn N (ZFSet.prod FS (aleph1In N)))
  have hC : C ∈ N := by
    refine sep_mem_of_definable ?_ (powersetIn_mem hp)
    unfold Ranked
    zfdef [hsn]
    exact fun _ h _ h' ↦ snoc_mem_model h h'
  have hr : Ranked N T (ZFSet.sUnion C) := by
    intro p hp'
    obtain ⟨r, hr, hpr⟩ := ZFSet.mem_sUnion.mp hp'
    obtain ⟨u, hu, a, ha, rfl, h⟩ := (ZFSet.mem_sep.mp hr).2 p hpr
    refine ⟨u, hu, a, ha, rfl, h.imp_right fun h m hm ↦ ?_⟩
    obtain ⟨k, hk, hmk, b, hb, h⟩ := h m hm
    exact ⟨k, hk, hmk, b, hb, ZFSet.mem_sUnion.mpr ⟨r, hr, h⟩⟩
  have hrN : ZFSet.sUnion C ∈ N := sUnion_mem hC
  have hrs : ZFSet.sUnion C ⊆ ZFSet.prod FS (aleph1In N) := fun p hp' ↦ by
    obtain ⟨u, hu, a, ha, rfl, -⟩ := hr p hp'
    exact ZFSet.pair_mem_prod.mpr ⟨hu, ha⟩
  have hmax (u : ZFSet.{u}) (hu : u ∈ FS.{u}) (a : ZFSet.{u}) (ha : a ∈ aleph1In N) (h : u ∈ T ∨
      ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ∃ b ∈ a,
        ZFSet.pair (snoc u k) b ∈ ZFSet.sUnion C) : ZFSet.pair u a ∈ ZFSet.sUnion C := by
    refine ZFSet.mem_sUnion.mpr ⟨insert (ZFSet.pair u a) (ZFSet.sUnion C), ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hp).mpr ⟨insert_mem (pair_mem (TransitiveModel.trans hF hu)
        (TransitiveModel.trans h1 ha)) hrN, fun p hp' ↦ ?_⟩, fun p hp' ↦ ?_⟩, ZFSet.mem_insert _ _⟩
    · rcases ZFSet.mem_insert_iff.mp hp' with rfl | hp'
      exacts [ZFSet.pair_mem_prod.mpr ⟨hu, ha⟩, hrs hp']
    · have key {w c : ZFSet.{u}} (h : w ∈ T ∨ ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          m ⊆ k ∧ ∃ b ∈ c, ZFSet.pair (snoc w k) b ∈ ZFSet.sUnion C) : w ∈ T ∨
            ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ∃ b ∈ c,
              ZFSet.pair (snoc w k) b ∈ insert (ZFSet.pair u a) (ZFSet.sUnion C) :=
        h.imp_right fun h m hm ↦ by
          obtain ⟨k, hk, hmk, b, hb, h⟩ := h m hm
          exact ⟨k, hk, hmk, b, hb, ZFSet.mem_insert_of_mem _ h⟩
      rcases ZFSet.mem_insert_iff.mp hp' with rfl | hp'
      · exact ⟨u, hu, a, ha, rfl, key h⟩
      · obtain ⟨w, hw', c, hc, rfl, h⟩ := hr p hp'
        exact ⟨w, hw', c, hc, rfl, key h⟩
  refine ⟨_, hrN, hr, fun u hu hud ↦ ⟨fun hT ↦ hud (mem_dom.mpr
    ⟨∅, hmax u hu ∅ (omega_subset_aleph1In ZFSet.omega_zero) (.inl hT)⟩), ?_⟩⟩
  by_contra! hno
  have huN := TransitiveModel.trans hF hu
  generalize ZFSet.sUnion C = r at *
  have hI : ZFSet.sep (fun k ↦ ∃ b ∈ aleph1In N, ZFSet.pair (snoc u k) b ∈ r)
      ZFSet.omega ∈ N := by
    refine sep_mem_of_definable ?_ hw
    zfdef [hsn]
    exact fun _ h _ h' ↦ snoc_mem_model h h'
  obtain ⟨a, ha, hb⟩ := exists_countable_bound hI (isCountableIn_of_subset hI hw ZFSet.sep_subset
    isCountableIn_omega) (R := fun k b ↦ ZFSet.pair (snoc u k) b ∈ r) (by
      zfdef [hsn]
      exact fun _ h _ h' ↦ snoc_mem_model h h') fun k hk ↦ (ZFSet.mem_sep.mp hk).2
  refine hud (mem_dom.mpr ⟨a, hmax u hu a ha (.inr fun m hm ↦ ?_)⟩)
  obtain ⟨k, hk, hmk, hkd⟩ := hno m hm
  obtain ⟨b, hkb⟩ := mem_dom.mp hkd
  exact ⟨k, hk, hmk, hb k (ZFSet.mem_sep.mpr ⟨hk, b, (ZFSet.pair_mem_prod.mp (hrs hkb)).2, hkb⟩)⟩

/-- A sequence in the domain has an extension in `T` which fits any given function. -/
private theorem Ranked.exists_fits {T r a : ZFSet.{u}} (h : Ranked N T r)
    {f : ZFSet.{u} → ZFSet.{u}} (hf : ∀ u ∈ FS.{u}, f u ∈ ZFSet.omega.{u}) :
    ∀ u, ZFSet.pair u a ∈ r → ∃ t ∈ FS.{u}, t ∈ T ∧ Fits t u f := by
  induction a using ZFSet.inductionOn with
  | h a ih =>
    intro u hua
    obtain ⟨u', hu, a', -, he, h⟩ := h _ hua
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rcases h with h | h
    · exact ⟨u, hu, h, .refl⟩
    · obtain ⟨k, hk, hfk, b, hb, h⟩ := h _ (hf u hu)
      obtain ⟨t, ht, htT, h⟩ := ih b hb _ h
      exact ⟨t, ht, htT, h.of_snoc ht hu hk hfk⟩

/-- **Fitting functions outside the model.** Below each condition of the model there is one in a
given dense set whose new values are also at least the values of a function outside the model. -/
theorem exists_fitting {D s φ : ZFSet.{u}} (hD : D ∈ N)
    (hd : ∀ s ∈ FS.{u}, ∀ φ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ∃ t ∈ FS.{u},
      ∃ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ZFSet.pair t ψ ∈ D ∧ HLe t ψ s φ) (hs : s ∈ FS.{u})
    (hφ : φ ∈ funsIn N FS.{u} ZFSet.omega.{u}) {f : ZFSet.{u} → ZFSet.{u}}
    (hf : ∀ u ∈ FS.{u}, f u ∈ ZFSet.omega.{u}) : ∃ t ∈ FS.{u},
      ∃ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ZFSet.pair t ψ ∈ D ∧ HLe t ψ s φ ∧ Fits t s f := by
  have hF : FS.{u} ∈ N := FS_mem
  have hw := omega_mem (M := N)
  have hsn := definable_snoc (N := N)
  have hG := funsIn_mem hF hw
  have hφN := TransitiveModel.trans hG hφ
  have hφf := ((mem_funsIn hF hw).mp hφ).2
  have hφg {u : ZFSet.{u}} (hu : u ∈ FS.{u}) : ZFSet.pair u (apply φ u) ∈ φ :=
    pair_apply_mem (isFunction_of_isFunc hφf) ((dom_eq_of_isFunc hφf).symm ▸ hu)
  let T := ZFSet.sep (fun t ↦ ∃ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ZFSet.pair t ψ ∈ D ∧
    ∀ u ∈ FS.{u}, ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair u i ∈ φ →
      ZFSet.pair u j ∈ ψ → i ⊆ j) FS.{u}
  have hT : T ∈ N := by
    refine sep_mem_of_definable ?_ hF
    generalize funsIn N FS.{u} ZFSet.omega.{u} = G at *
    zfdef
  have hTi {t ψ : ZFSet.{u}} (ht : t ∈ FS.{u}) (hψ : ψ ∈ funsIn N FS.{u} ZFSet.omega.{u})
      (h : ZFSet.pair t ψ ∈ D) (hle : ∀ u ∈ FS.{u}, apply φ u ⊆ apply ψ u) : t ∈ T := by
    refine ZFSet.mem_sep.mpr ⟨ht, ψ, hψ, h, fun u hu i _ j _ h1 h2 ↦ ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hφf) h1,
      ← apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn hF hw).mp hψ).2) h2]
    exact hle u hu
  obtain ⟨r, hrN, hr, hrT⟩ := exists_ranked hT
  by_cases hsr : s ∈ dom r
  · obtain ⟨a, ha⟩ := mem_dom.mp hsr
    have hφw {u : ZFSet.{u}} (hu : u ∈ FS.{u}) := apply_mem_codomain hφf hu
    obtain ⟨t, ht, htT, h⟩ := hr.exists_fits (f := fun u ↦ apply φ u ∪ f u)
      (fun u hu ↦ omega_union (hφw hu) (hf u hu)) s ha
    obtain ⟨-, ψ, hψ, htD, hle⟩ := ZFSet.mem_sep.mp htT
    have hψf := ((mem_funsIn hF hw).mp hψ).2
    refine ⟨t, ht, ψ, hψ, htD, hLe_iff.mpr ⟨h.mono fun u _ _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun u hu ↦ hle u hu _ (hφw hu) _ (apply_mem_codomain hψf hu) (hφg hu) (pair_apply_mem
        (isFunction_of_isFunc hψf) ((dom_eq_of_isFunc hψf).symm ▸ hu))⟩,
      h.mono fun u _ _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  -- otherwise a function in the model avoids the domain
  exfalso
  obtain ⟨h, hh, hhf, hhs⟩ := exists_selector_of_definable hF hw (P := fun u m ↦ u ∉ dom r →
    ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → snoc u k ∉ dom r) (by
      zfdef [hsn]
      exact fun _ h _ h' ↦ snoc_mem_model h h') fun u hu ↦ by
        by_cases hud : u ∈ dom r
        · exact ⟨∅, ZFSet.omega_zero, fun h ↦ (h hud).elim⟩
        · obtain ⟨-, m, hm, h⟩ := hrT u hu hud
          exact ⟨m, hm, fun _ ↦ h⟩
  obtain ⟨χ, hχ, hle⟩ := exists_upper ((mem_funsIn hF hw).mpr ⟨hh, hhf⟩) hφ
  obtain ⟨t, ht, ψ, hψ, htD, hle'⟩ := hd s hs χ hχ
  have key : ∀ v, v ∈ FS.{u} → s ⊆ v → v ⊆ t → v ∉ dom r := by
    intro v hv
    refine IndependentSplitting.fs_induction (Q := fun v ↦ s ⊆ v → v ⊆ t → v ∉ dom r)
      (fun h0 _ ↦ ?_) (fun w hw' k hk ih h1 h2 ↦ ?_) hv
    · rwa [show ∅ = s from ((ZFSet.eq_empty s).mpr fun x hx ↦
        ZFSet.notMem_empty x (h0 hx)).symm]
    · rcases (subset_snoc_iff hs hw' hk).mp h1 with h1 | h1
      · exact h1 ▸ hsr
      · exact hhs w hw' (ih h1 ((subset_snoc _ _).trans h2)) k hk
          ((hle w hw').1.trans (hle'.2.2 w hw' k hk h1 h2))
  exact (hrT t ht (key t ht hle'.1 fun _ h ↦ h)).1 (hTi ht hψ htD fun u hu ↦
    (hle u hu).2.trans (hle'.2.1 u hu))

end TopologyByExample.Forcing.Hechler
