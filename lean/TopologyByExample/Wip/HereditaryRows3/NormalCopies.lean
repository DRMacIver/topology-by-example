/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# Copies of two posets with a fixed coding of the finite parts

The conditions of the poset of finite free sets and of Hechler forcing are pairs of a finite set and
an infinite object. A copy of such a poset on `ω₁` is normal if the finite part of each condition
is given by a coding in the ground model. Then many facts about the poset can be read off from the
restriction of the copied order to a countable ordinal.

* `Coding`: a coding of pairs of a finite set and a countable ordinal, and of pairs of a finite
  sequence and a countable ordinal.
* `FreePoset.Normal`, `Hechler.Normal`: normal copies.
* `FreePoset.exists_normal`, `Hechler.exists_normal`: under CH there are normal copies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Each element of `O` codes a finite subset of `O`, a finite sequence and an element of `O`. The
relation `J` gives the first and the last entry, and `L` gives the last two. -/
structure Coding (O J L : ZFSet.{u}) : Prop where
  total : ∀ ζ ∈ O, ∃ a, a ⊆ O ∧ {x | x ∈ a}.Finite ∧ ∃ s ∈ Hechler.FS.{u}, ∃ i ∈ O,
    ZFSet.pair ζ (ZFSet.pair a i) ∈ J ∧ ZFSet.pair ζ (ZFSet.pair s i) ∈ L
  surj : ∀ a, a ⊆ O → {x | x ∈ a}.Finite → ∀ s ∈ Hechler.FS.{u}, ∀ i ∈ O, ∃ ζ ∈ O,
    ZFSet.pair ζ (ZFSet.pair a i) ∈ J ∧ ZFSet.pair ζ (ZFSet.pair s i) ∈ L
  uniq : ∀ ζ a a' i i', ZFSet.pair ζ (ZFSet.pair a i) ∈ J → ZFSet.pair ζ (ZFSet.pair a' i') ∈ J →
    a = a' ∧ i = i'
  uniq' : ∀ ζ s s' i i', ZFSet.pair ζ (ZFSet.pair s i) ∈ L → ZFSet.pair ζ (ZFSet.pair s' i') ∈ L →
    s = s' ∧ i = i'
  zero : ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ J ∧ ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ L

section Pullback

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A copy of an order gives an order for each other coding of the conditions. -/
private theorem exists_pullback {O A P R₀ e₀ e : ZFSet.{u}} (hO : O ∈ N) (hA : A ∈ N) (hP : P ∈ N)
    (hR₀ : R₀ ∈ N) (he₀ : e₀ ∈ N) (he : e ∈ N)
    {ord : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hsurj : ∀ s ∈ A, ∀ F ∈ P, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s F) ∈ e₀)
    (hle : ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ A, ∀ t ∈ A, ∀ F ∈ P, ∀ H ∈ P,
      ZFSet.pair ξ (ZFSet.pair s F) ∈ e₀ → ZFSet.pair η (ZFSet.pair t H) ∈ e₀ →
        (ZFSet.pair ξ η ∈ R₀ ↔ ord s F t H))
    (hu : ∀ ζ p q, ZFSet.pair ζ p ∈ e → ZFSet.pair ζ q ∈ e → p = q) :
    ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ A, ∀ t ∈ A, ∀ F ∈ P, ∀ H ∈ P,
      ZFSet.pair ξ (ZFSet.pair s F) ∈ e → ZFSet.pair η (ZFSet.pair t H) ∈ e →
        (ZFSet.pair ξ η ∈ R ↔ ord s F t H) := by
  let R := ZFSet.sep (fun r ↦ ∃ ξ ∈ O, ∃ η ∈ O, r = ZFSet.pair ξ η ∧ ∃ s ∈ A, ∃ t ∈ A,
    ∃ F ∈ P, ∃ H ∈ P, ZFSet.pair ξ (ZFSet.pair s F) ∈ e ∧ ZFSet.pair η (ZFSet.pair t H) ∈ e ∧
      ∃ ξ' ∈ O, ∃ η' ∈ O, ZFSet.pair ξ' (ZFSet.pair s F) ∈ e₀ ∧
        ZFSet.pair η' (ZFSet.pair t H) ∈ e₀ ∧ ZFSet.pair ξ' η' ∈ R₀) (ZFSet.prod O O)
  refine ⟨R, sep_mem_of_definable (by zfdef) (prod_mem hO hO), ZFSet.sep_subset,
    fun ξ hξ η hη s hs t ht F hF H hH h1 h2 ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨-, ξ₁, -, η₁, -, hp, s₁, hs₁, t₁, ht₁, F₁, hF₁, H₁, hH₁, h3, h4, ξ', hξ', η', hη',
      h5, h6, h7⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu _ _ _ h1 h3)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu _ _ _ h2 h4)
    exact (hle ξ' hξ' η' hη' s hs t ht F hF H hH h5 h6).mp h7
  · obtain ⟨ξ', hξ', h5⟩ := hsurj s hs F hF
    obtain ⟨η', hη', h6⟩ := hsurj t ht H hH
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl, s, hs, t, ht, F,
      hF, H, hH, h1, h2, ξ', hξ', η', hη', h5, h6, (hle ξ' hξ' η' hη' s hs t ht F hF H hH h5
        h6).mpr h⟩

end Pullback

namespace Hechler

/-- The copy `e` of Hechler forcing is normal for the coding `L`: the last entry of the code
determines the function, by `φ`. The set `G` consists of all functions. -/
structure Normal (G O L e φ : ZFSet.{u}) : Prop where
  val : ∀ i ∈ O, ∃ F ∈ G, ZFSet.pair i F ∈ φ
  cond : ∀ ζ ∈ O, ∀ s ∈ FS.{u}, ∀ i ∈ O, ∀ F ∈ G, ZFSet.pair ζ (ZFSet.pair s i) ∈ L →
    ZFSet.pair i F ∈ φ → ZFSet.pair ζ (ZFSet.pair s F) ∈ e

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O e : ZFSet.{u}}

/-- A copy gives one condition to each element. -/
theorem IsCopy.uniq (h : IsCopy N R O e) {ζ s t F H : ZFSet.{u}} (hζ : ζ ∈ O) (hs : s ∈ FS.{u})
    (ht : t ∈ FS.{u}) (hF : F ∈ funsIn N FS.{u} ZFSet.omega.{u})
    (hH : H ∈ funsIn N FS.{u} ZFSet.omega.{u}) (h1 : ZFSet.pair ζ (ZFSet.pair s F) ∈ e)
    (h2 : ZFSet.pair ζ (ZFSet.pair t H) ∈ e) : s = t ∧ F = H := by
  have hr := h.refl hζ
  have h3 := (h.le_iff ζ hζ ζ hζ s hs t ht F hF H hH h1 h2).mp hr
  have h4 := (h.le_iff ζ hζ ζ hζ t ht s hs H hH F hF h2 h1).mp hr
  refine ⟨h4.1.antisymm h3.1, ?_⟩
  have hF' := ((mem_funsIn FS_mem omega_mem).mp hF).2
  have hH' := ((mem_funsIn FS_mem omega_mem).mp hH).2
  have key {F H : ZFSet.{u}} (hF : ZFSet.IsFunc FS.{u} ZFSet.omega.{u} F)
      (hH : ZFSet.IsFunc FS.{u} ZFSet.omega.{u} H) (h : ∀ u ∈ FS.{u}, apply F u = apply H u) :
      F ⊆ H := by
    intro p hp
    obtain ⟨u, hu, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact (mem_iff_apply hH hu).mpr (((mem_iff_apply hF hu).mp hp).trans (h u hu))
  have he (u : ZFSet.{u}) (hu : u ∈ FS.{u}) : apply F u = apply H u :=
    (h4.2.1 u hu).antisymm (h3.2.1 u hu)
  exact (key hF' hH' he).antisymm (key hH' hF' fun u hu ↦ (he u hu).symm)

/-- Under the continuum hypothesis Hechler forcing has a normal copy. -/
theorem exists_normal (hCH : CHIn N) {J L : ZFSet.{u}} (hc : Coding (aleph1In N) J L)
    (hL : L ∈ N) : ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ ∃ e ∈ N,
      IsCopy N R (aleph1In N) e ∧ ∃ φ ∈ N, Normal (funsIn N FS ZFSet.omega) (aleph1In N) L e φ := by
  have h1 := aleph1In_mem (M := N)
  have hFS : FS.{u} ∈ N := FS_mem
  obtain ⟨R₀, hR₀, -, e₀, he₀, h₀⟩ := Hechler.exists_isCopy hCH
  obtain ⟨G, hG⟩ : ∃ G, G = funsIn N FS.{u} ZFSet.omega.{u} := ⟨_, rfl⟩
  have hGN : G ∈ N := hG ▸ funsIn_mem hFS omega_mem
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable h1 hGN
    (P := fun i F ↦ ∃ s ∈ FS.{u}, ZFSet.pair i (ZFSet.pair s F) ∈ e₀) (by zfdef) fun i hi ↦ by
      obtain ⟨s, hs, F, hF, h⟩ := h₀.total i hi
      exact ⟨F, hG ▸ hF, s, hs, h⟩
  have hφu := (isFunction_of_isFunc hφf).2
  have hφv {i : ZFSet.{u}} (hi : i ∈ aleph1In N) : ZFSet.pair i (apply φ i) ∈ φ :=
    pair_apply_mem (isFunction_of_isFunc hφf) ((dom_eq_of_isFunc hφf).symm ▸ hi)
  have hφe {i s F : ZFSet.{u}} (hi : i ∈ aleph1In N) (hs : s ∈ FS.{u}) (hF : F ∈ G)
      (h : ZFSet.pair i (ZFSet.pair s F) ∈ e₀) : ZFSet.pair i F ∈ φ := by
    obtain ⟨t, ht, h2⟩ := hφs i hi
    have := h₀.uniq hi hs ht (hG ▸ hF) (hG ▸ apply_mem_codomain hφf hi) h h2
    exact this.2 ▸ hφv hi
  let e := ZFSet.sep (fun r ↦ ∃ ζ ∈ aleph1In N, ∃ s ∈ FS.{u}, ∃ F ∈ G,
    r = ZFSet.pair ζ (ZFSet.pair s F) ∧ ∃ i ∈ aleph1In N, ZFSet.pair ζ (ZFSet.pair s i) ∈ L ∧
      ZFSet.pair i F ∈ φ) (ZFSet.prod (aleph1In N) (ZFSet.prod FS G))
  have he : e ∈ N := sep_mem_of_definable (by zfdef) (prod_mem h1 (prod_mem hFS hGN))
  have hem {ζ s F : ZFSet.{u}} : ZFSet.pair ζ (ZFSet.pair s F) ∈ e ↔ ζ ∈ aleph1In N ∧ s ∈ FS.{u} ∧
      F ∈ G ∧ ∃ i ∈ aleph1In N, ZFSet.pair ζ (ZFSet.pair s i) ∈ L ∧ ZFSet.pair i F ∈ φ := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3, h4⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨h1, ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩⟩, ζ, h1, s, h2, F, h3, rfl, h4⟩⟩
    rintro ⟨-, ζ', h1, s', h2, F', h3, hp, h4⟩
    obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨h1, h2, h3, h4⟩
  obtain ⟨R, hR, hRs, hle⟩ := exists_pullback h1 hFS hGN hR₀ he₀ he
    (fun s hs F hF ↦ h₀.surj s hs F (hG ▸ hF))
    (fun ξ hξ η hη s hs t ht F hF H hH ↦ h₀.le_iff ξ hξ η hη s hs t ht F (hG ▸ hF) H (hG ▸ hH))
    fun ζ p q hp hq ↦ by
      obtain ⟨-, ζ₁, -, s, hs, F, hF, hp', -⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, ζ₂, -, t, ht, H, hH, hq', -⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp hq'
      obtain ⟨-, -, -, i, -, h2, h3⟩ := hem.mp hp
      obtain ⟨-, -, -, j, -, h4, h5⟩ := hem.mp hq
      obtain ⟨rfl, rfl⟩ := hc.uniq' _ _ _ _ _ h2 h4
      rw [hφu _ _ _ h3 h5]
  subst hG
  refine ⟨R, hR, hRs, e, he, ⟨fun ζ hζ ↦ ?_, fun s hs F hF ↦ ?_, ?_, hle⟩, φ, hφ,
    fun i hi ↦ ⟨_, apply_mem_codomain hφf hi, hφv hi⟩, fun ζ hζ s hs i hi F hF h2 h3 ↦
      hem.mpr ⟨hζ, hs, hF, i, hi, h2, h3⟩⟩
  · obtain ⟨-, -, -, s, hs, i, hi, -, h⟩ := hc.total ζ hζ
    exact ⟨s, hs, _, apply_mem_codomain hφf hi, hem.mpr ⟨hζ, hs, apply_mem_codomain hφf hi, i, hi,
      h, hφv hi⟩⟩
  · obtain ⟨i, hi, h⟩ := h₀.surj ∅ empty_mem_finSeqs_omega F hF
    obtain ⟨ζ, hζ, -, h2⟩ := hc.surj ∅ (ZFSet.empty_subset _) (by simp) s hs i hi
    exact ⟨ζ, hζ, hem.mpr ⟨hζ, hs, hF, i, hi, h2, hφe hi empty_mem_finSeqs_omega hF h⟩⟩
  · obtain ⟨F, hF, hF0, h⟩ := h₀.zero
    have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
    exact ⟨F, hF, hF0, hem.mpr ⟨h0, empty_mem_finSeqs_omega, hF, ∅, h0, hc.zero.2,
      hφe h0 empty_mem_finSeqs_omega hF h⟩⟩

end Hechler

namespace FreePoset

/-- The copy `e` of the poset of finite free sets is normal for the coding `J`. The last entry `i`
of a code determines the promises, by `φ`, and all promised sets are subsets of `i`. If `i` codes a
nonempty finite subset `c` of `i`, then `c` is promised if it is bounded, and there are no promises
otherwise. The sets `A`, `D` and `P` consist of the finite free sets, the bounded sets and the
promises, and `Q` consists of all finite sets. -/
structure Normal (A D P O Q J e φ : ZFSet.{u}) : Prop where
  val : ∀ i ∈ O, ∃ F ∈ P, ZFSet.pair i F ∈ φ
  free : ∀ ζ ∈ O, ∀ a ∈ Q, ∀ i ∈ O, ∀ F ∈ P, ZFSet.pair ζ (ZFSet.pair a i) ∈ J →
    ZFSet.pair i F ∈ φ → a ∈ A → ZFSet.pair ζ (ZFSet.pair a F) ∈ e
  notFree : ∀ ζ ∈ O, ∀ a ∈ Q, ∀ i ∈ O, ∀ F ∈ P, ZFSet.pair ζ (ZFSet.pair a i) ∈ J →
    ZFSet.pair i F ∈ φ → a ∉ A → ∃ z ∈ Q, z = ∅ ∧ ZFSet.pair ζ (ZFSet.pair z F) ∈ e
  small : ∀ i ∈ O, ∀ F ∈ P, ZFSet.pair i F ∈ φ → ∀ z ∈ F, z ⊆ i
  test : ∀ i ∈ O, ∀ c ∈ Q, ∀ j ∈ O, ZFSet.pair i (ZFSet.pair c j) ∈ J → c ≠ ∅ → c ⊆ i →
    ∀ F ∈ P, ZFSet.pair i F ∈ φ → (c ∈ D → c ∈ F) ∧ (c ∉ D → F = ∅)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S R e O : ZFSet.{u}}

/-- A copy gives one condition to each element. -/
theorem IsCopy.uniq {A P : ZFSet.{u}} (h : IsCopy A P R O e) {ζ s t F H : ZFSet.{u}} (hζ : ζ ∈ O)
    (hs : s ∈ A) (ht : t ∈ A) (hF : F ∈ P) (hH : H ∈ P)
    (h1 : ZFSet.pair ζ (ZFSet.pair s F) ∈ e) (h2 : ZFSet.pair ζ (ZFSet.pair t H) ∈ e) :
    s = t ∧ F = H := by
  have hr := h.refl hζ
  have h3 := (h.le_iff ζ hζ ζ hζ s hs t ht F hF H hH h1 h2).mp hr
  have h4 := (h.le_iff ζ hζ ζ hζ t ht s hs H hH F hF h2 h1).mp hr
  exact ⟨h4.1.antisymm h3.1, h4.2.1.antisymm h3.2.1⟩

/-- Each promise occurs at arbitrarily late places of a copy, also after a coding. -/
private theorem exists_late {R₀ e₀ J L : ZFSet.{u}} (hS : Thin N S)
    (h₀ : IsCopy (freeParts N S) (promises N S) R₀ (aleph1In N) e₀) (he₀ : e₀ ∈ N)
    (hc : Coding (aleph1In N) J L) (hJ : J ∈ N) {F γ : ZFSet.{u}} (hF : F ∈ promises N S)
    (hγ : γ ∈ aleph1In N) : ∃ i ∈ aleph1In N, γ ⊆ i ∧ ∃ j ∈ aleph1In N,
      ZFSet.pair i (ZFSet.pair ∅ j) ∈ J ∧ ∃ t ∈ freeParts N S,
        ZFSet.pair j (ZFSet.pair t F) ∈ e₀ := by
  have h1 := aleph1In_mem (M := N)
  have hγN := TransitiveModel.trans h1 hγ
  have hA := freeParts_mem hS.mem
  have hFN := TransitiveModel.trans (promises_mem hS.mem) hF
  by_contra! hno
  have hsing {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : {α} ∈ freeParts N S :=
    mem_freeParts.mpr ⟨singleton_mem (TransitiveModel.trans h1 hα),
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hα, by simp, fun α' h1 β' h2 h3 ↦
        (ZFSet.mem_irrefl β' (((ZFSet.mem_singleton.mp h1).trans
          (ZFSet.mem_singleton.mp h2).symm) ▸ h3)).elim⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable h1 h1 (P := fun α i ↦
    ∃ j ∈ aleph1In N, ZFSet.pair i (ZFSet.pair ∅ j) ∈ J ∧ ∃ t ∈ freeParts N S, α ∈ t ∧
      (∀ x ∈ t, x = α) ∧ ZFSet.pair j (ZFSet.pair t F) ∈ e₀) (by zfdef) fun α hα ↦ by
        obtain ⟨j, hj, h⟩ := h₀.surj _ (hsing hα) F hF
        obtain ⟨i, hi, h2, -⟩ := hc.surj ∅ (ZFSet.empty_subset _) (by simp) ∅
          empty_mem_finSeqs_omega j hj
        exact ⟨i, hi, j, hj, h2, _, hsing hα, ZFSet.mem_singleton.mpr rfl,
          fun x ↦ ZFSet.mem_singleton.mp, h⟩
  have hgγ {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : apply g α ∈ γ := by
    have hi := apply_mem_codomain hgf hα
    obtain ⟨j, hj, h2, t, ht, -, -, h3⟩ := hgs α hα
    by_contra hn
    exact hno _ hi (((isOrdinal_aleph1In.mem hi).notMem_iff_subset
      (isOrdinal_aleph1In.mem hγ)).mp hn) j hj h2 t ht h3
  have hgu := isFunction_of_isFunc hgf
  refine not_isCountableIn_aleph1In (hasInjectionIn_trans h1 hγN omega_mem ⟨g, hg, ⟨fun p hp ↦ ?_,
    hgf.2⟩, fun α hα β hβ k _ h2 h3 ↦ ?_⟩ (isCountableIn_of_mem_aleph1In hγ))
  · obtain ⟨α, hα, i, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, apply_eq_of_mem hgu hp ▸ hgγ hα⟩
  · obtain ⟨j, hj, h4, t, ht, hαt, -, h5⟩ := hgs α hα
    obtain ⟨j', -, h6, t', ht', -, hβt, h7⟩ := hgs β hβ
    rw [apply_eq_of_mem hgu h2] at h4
    rw [apply_eq_of_mem hgu h3] at h6
    obtain rfl := (hc.uniq _ _ _ _ _ h4 h6).2
    obtain rfl := (h₀.uniq hj ht ht' hF hF h5 h7).1
    exact hβt α hαt

/-- Under the continuum hypothesis the poset of finite free sets of a thin relation has a normal
copy. -/
theorem exists_normal (hCH : CHIn N) (hS : Thin N S) {J L Q : ZFSet.{u}}
    (hc : Coding (aleph1In N) J L) (hJ : J ∈ N) (hQ : Q ∈ N)
    (hQm : ∀ a, a ∈ Q ↔ a ⊆ aleph1In N ∧ {x | x ∈ a}.Finite) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ ∃ e ∈ N,
      IsCopy (freeParts N S) (promises N S) R (aleph1In N) e ∧ ∃ φ ∈ N,
        Normal (freeParts N S) (boundedSets N S) (promises N S) (aleph1In N) Q J e φ := by
  have h1 := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hBN := boundedSets_mem hS.mem
  obtain ⟨R₀, hR₀, -, e₀, he₀, h₀⟩ := hS.exists_isCopy hCH
  have hlate {F γ : ZFSet.{u}} (hF : F ∈ promises N S) (hγ : γ ∈ aleph1In N) :=
    exists_late hS h₀ he₀ hc hJ hF hγ
  have hbd {F : ZFSet.{u}} (hF : F ∈ promises N S) :=
    hS.exists_bound hF (empty_mem_freeParts (N := N) (S := S))
  have hsing {c : ZFSet.{u}} (hcB : c ∈ boundedSets N S) : {c} ∈ promises N S :=
    (mem_promises hBN).mpr ⟨singleton_mem (TransitiveModel.trans hBN hcB),
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hcB, by simp⟩
  obtain ⟨A, hAe⟩ : ∃ A, A = freeParts N S := ⟨_, rfl⟩
  obtain ⟨P, hPe⟩ : ∃ P, P = promises N S := ⟨_, rfl⟩
  obtain ⟨D, hDe⟩ : ∃ D, D = boundedSets N S := ⟨_, rfl⟩
  have hA : A ∈ N := hAe ▸ freeParts_mem hS.mem
  have hP : P ∈ N := hPe ▸ promises_mem hS.mem
  have hD : D ∈ N := hDe ▸ hBN
  have hAQ {a : ZFSet.{u}} (ha : a ∈ A) : a ∈ Q := by
    obtain ⟨-, h2, h3, -⟩ := mem_freeParts.mp (hAe ▸ ha)
    exact (hQm a).mpr ⟨h2, h3⟩
  have h0A : ∅ ∈ A := hAe ▸ empty_mem_freeParts
  have h0P : ∅ ∈ P := hPe ▸ empty_mem_promises hS.mem
  rw [← hAe, ← hPe] at h₀
  simp only [← hAe, ← hPe, ← hDe] at hlate hbd hsing ⊢
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable h1 hP (P := fun i F ↦
    (∀ z ∈ F, z ⊆ i) ∧ ∀ c ∈ Q, ∀ j ∈ aleph1In N, ZFSet.pair i (ZFSet.pair c j) ∈ J →
      (c ≠ ∅ → c ⊆ i → (c ∈ D → c ∈ F) ∧ (c ∉ D → F = ∅)) ∧ (c = ∅ → ∀ t ∈ A, ∀ F' ∈ P,
        ZFSet.pair j (ZFSet.pair t F') ∈ e₀ → (∀ z ∈ F', z ⊆ i) → F = F')) (by zfdef)
    fun i hi ↦ by
      obtain ⟨c, hcs, hcf, -, -, j, hj, hij, -⟩ := hc.total i hi
      have hu {c' j' : ZFSet.{u}} (h : ZFSet.pair i (ZFSet.pair c' j') ∈ J) : c = c' ∧ j = j' :=
        hc.uniq _ _ _ _ _ hij h
      by_cases hc0 : c = ∅
      · obtain ⟨t, ht, F, hF, h⟩ := h₀.total j hj
        by_cases hs : ∀ z ∈ F, z ⊆ i
        · refine ⟨F, hF, hs, fun c' _ j' _ h' ↦ ?_⟩
          obtain ⟨rfl, rfl⟩ := hu h'
          exact ⟨fun h ↦ (h hc0).elim, fun _ t' ht' F' hF' h2 _ ↦ (h₀.uniq hj ht ht' hF hF' h h2).2⟩
        · refine ⟨∅, h0P, fun z hz ↦ (ZFSet.notMem_empty z hz).elim, fun c' _ j' _ h' ↦ ?_⟩
          obtain ⟨rfl, rfl⟩ := hu h'
          exact ⟨fun h ↦ (h hc0).elim, fun _ t' ht' F' hF' h2 h3 ↦
            (hs ((h₀.uniq hj ht ht' hF hF' h h2).2 ▸ h3)).elim⟩
      · by_cases hs : c ∈ D ∧ c ⊆ i
        · refine ⟨{c}, hsing hs.1, fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hs.2,
            fun c' _ j' _ h' ↦ ?_⟩
          obtain ⟨rfl, rfl⟩ := hu h'
          exact ⟨fun _ _ ↦ ⟨fun _ ↦ ZFSet.mem_singleton.mpr rfl, fun h ↦ (h hs.1).elim⟩,
            fun h ↦ (hc0 h).elim⟩
        · refine ⟨∅, h0P, fun z hz ↦ (ZFSet.notMem_empty z hz).elim, fun c' _ j' _ h' ↦ ?_⟩
          obtain ⟨rfl, rfl⟩ := hu h'
          exact ⟨fun _ h2 ↦ ⟨fun h ↦ (hs ⟨h, h2⟩).elim, fun _ ↦ rfl⟩, fun h ↦ (hc0 h).elim⟩
  have hφu := (isFunction_of_isFunc hφf).2
  have hφa {i F : ZFSet.{u}} (h : ZFSet.pair i F ∈ φ) : apply φ i = F :=
    apply_eq_of_mem (isFunction_of_isFunc hφf) h
  have hφv {i : ZFSet.{u}} (hi : i ∈ aleph1In N) : ZFSet.pair i (apply φ i) ∈ φ :=
    pair_apply_mem (isFunction_of_isFunc hφf) ((dom_eq_of_isFunc hφf).symm ▸ hi)
  let e := ZFSet.sep (fun r ↦ ∃ ζ ∈ aleph1In N, ∃ s ∈ A, ∃ F ∈ P,
    r = ZFSet.pair ζ (ZFSet.pair s F) ∧ ∃ i ∈ aleph1In N, ∃ a ∈ Q,
      ZFSet.pair ζ (ZFSet.pair a i) ∈ J ∧ ZFSet.pair i F ∈ φ ∧ (a ∈ A → s = a) ∧ (a ∉ A → s = ∅))
        (ZFSet.prod (aleph1In N) (ZFSet.prod A P))
  have he : e ∈ N := sep_mem_of_definable (by zfdef) (prod_mem h1 (prod_mem hA hP))
  have hem {ζ s F : ZFSet.{u}} : ZFSet.pair ζ (ZFSet.pair s F) ∈ e ↔ ζ ∈ aleph1In N ∧ s ∈ A ∧
      F ∈ P ∧ ∃ i ∈ aleph1In N, ∃ a ∈ Q, ZFSet.pair ζ (ZFSet.pair a i) ∈ J ∧ ZFSet.pair i F ∈ φ ∧
        (a ∈ A → s = a) ∧ (a ∉ A → s = ∅) := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3, h4⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨h1, ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩⟩, ζ, h1, s, h2, F, h3, rfl, h4⟩⟩
    rintro ⟨-, ζ', h1, s', h2, F', h3, hp, h4⟩
    obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨h1, h2, h3, h4⟩
  obtain ⟨R, hR, hRs, hle⟩ := exists_pullback h1 hA hP hR₀ he₀ he h₀.surj h₀.le_iff
    fun ζ p q hp hq ↦ by
      obtain ⟨-, ζ₁, -, s, hs, F, hF, hp', -⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, ζ₂, -, t, ht, H, hH, hq', -⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp hq'
      obtain ⟨-, -, -, i, -, a, -, h2, h3, h4, h5⟩ := hem.mp hp
      obtain ⟨-, -, -, j, -, b, -, h2', h3', h4', h5'⟩ := hem.mp hq
      obtain ⟨rfl, rfl⟩ := hc.uniq _ _ _ _ _ h2 h2'
      rw [hφu _ _ _ h3 h3']
      by_cases haA : a ∈ A
      · rw [h4 haA, h4' haA]
      · rw [h5 haA, h5' haA]
  have hz0 : ∅ ∈ Q := hAQ h0A
  refine ⟨R, hR, hRs, e, he, ⟨fun ζ hζ ↦ ?_, fun s hs F hF ↦ ?_, ?_, hle⟩, φ, hφ,
    fun i hi ↦ ⟨_, apply_mem_codomain hφf hi, hφv hi⟩, fun ζ hζ a ha i hi F hF h2 h3 h4 ↦
      hem.mpr ⟨hζ, h4, hF, i, hi, a, ha, h2, h3, fun _ ↦ rfl, fun h ↦ (h h4).elim⟩,
    fun ζ hζ a ha i hi F hF h2 h3 h4 ↦ ⟨∅, hz0, rfl, hem.mpr ⟨hζ, h0A, hF, i, hi, a, ha, h2, h3,
      fun h ↦ (h4 h).elim, fun _ ↦ rfl⟩⟩, fun i hi F _ h ↦ hφa h ▸ (hφs i hi).1,
    fun i hi c hc j hj h2 h3 h4 F _ h ↦ hφa h ▸ ((hφs i hi).2 c hc j hj h2).1 h3 h4⟩
  · obtain ⟨a, has, haf, -, -, i, hi, h, -⟩ := hc.total ζ hζ
    have haQ := (hQm a).mpr ⟨has, haf⟩
    have hv := apply_mem_codomain hφf hi
    by_cases haA : a ∈ A
    · exact ⟨a, haA, _, hv, hem.mpr ⟨hζ, haA, hv, i, hi, a, haQ, h, hφv hi, fun _ ↦ rfl,
        fun h ↦ (h haA).elim⟩⟩
    · exact ⟨∅, h0A, _, hv, hem.mpr ⟨hζ, h0A, hv, i, hi, a, haQ, h, hφv hi,
        fun h ↦ (haA h).elim, fun _ ↦ rfl⟩⟩
  · obtain ⟨γ, hγ, hb⟩ := hbd hF
    obtain ⟨i, hi, hγi, j, hj, h2, t, ht, h3⟩ := hlate hF hγ
    have hF' : apply φ i = F := ((hφs i hi).2 ∅ hz0 j hj h2).2 rfl t ht F hF h3
      fun z hz x hx ↦ hγi (hb x (.inr ⟨z, hz, hx⟩))
    obtain ⟨ζ, hζ, h4, -⟩ := hc.surj s ((hQm s).mp (hAQ hs)).1 ((hQm s).mp (hAQ hs)).2 ∅
      empty_mem_finSeqs_omega i hi
    exact ⟨ζ, hζ, hem.mpr ⟨hζ, hs, hF, i, hi, s, hAQ hs, h4, hF' ▸ hφv hi, fun _ ↦ rfl,
      fun h ↦ (h hs).elim⟩⟩
  · obtain ⟨_, -, rfl, -, -, h⟩ := h₀.zero
    have hF' : apply φ ∅ = ∅ := ((hφs ∅ h0).2 ∅ hz0 ∅ h0 hc.zero.1).2 rfl ∅ h0A ∅ h0P h
      fun z hz ↦ (ZFSet.notMem_empty z hz).elim
    exact ⟨∅, h0, rfl, h0A, h0P, hem.mpr ⟨h0, h0A, h0P, ∅, h0, ∅, hz0, hc.zero.1,
      by simpa only [hF'] using hφv h0, fun _ ↦ rfl, fun _ ↦ rfl⟩⟩

end FreePoset

end TopologyByExample.Forcing
