/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
public import TopologyByExample.Forcing.PnRows.SouslinOrder
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.IndependentSplitting.Stationary

/-!
# Unbounded chains and antichains of tree orders

Let `S` be a tree order on `ω₁` in a model, and let `X` be an unbounded set in which there is no
unbounded antichain and no unbounded chain. Then the elements of `X` with unboundedly many
successors in `X` carry a Souslin order. If a larger model with the same `ω₁` destroys this Souslin
order, then `X` has an unbounded antichain there.

* `exists_spread`: an unbounded set has an unbounded subset which is as sparse as one wants.
* `exists_antichain_of_chain`: elements which leave an unbounded chain at large places give an
  unbounded antichain.
* `isSouslinOrder_fill`: the Souslin order.
* `exists_antichain_of_not_isSouslinOrder`: the antichain in the larger model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S X K C : ZFSet.{u}}

/-- The relation `S` holds between no two elements of `E`. -/
@[expose] def IsFree (S E : ZFSet.{u}) : Prop := ∀ x ∈ E, ∀ y ∈ E, ZFSet.pair x y ∉ S

/-- Each element of `C` is below all larger elements of `C`. -/
@[expose] def IsLinked (S C : ZFSet.{u}) : Prop := ∀ x ∈ C, ∀ y ∈ C, x ∈ y → ZFSet.pair x y ∈ S

/-- There is no unbounded chain in `X`. -/
@[expose] def NoChain (N : Set ZFSet.{u}) [TransitiveModel N] (S X : ZFSet.{u}) : Prop :=
  ∀ C ∈ N, C ⊆ X → IsLinked S C → ¬ IsCofinalAleph1In N C

/-- **Sparse subsets.** If each member of an unbounded set is related to a countable ordinal, then
there is an unbounded subset each member of which is related to an ordinal below all larger
members. -/
theorem exists_spread (hK : K ∈ N) (hKO : K ⊆ aleph1In N) (hKu : IsCofinalAleph1In N K)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (h : ∀ k ∈ K, ∃ β ∈ aleph1In N, R k β) :
    ∃ K' ∈ N, K' ⊆ K ∧ IsCofinalAleph1In N K' ∧ ∀ k ∈ K', ∀ l ∈ K', k ∈ l → ∃ β ∈ l, R k β := by
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨C, hC, hCc, hCl⟩ := exists_club_closed (M := N) (R := fun γ β ↦ γ ∈ K → R γ β)
    (by zfdef [hR]) fun γ _ ↦ by
      by_cases hγ : γ ∈ K
      · obtain ⟨β, hβ, h⟩ := h γ hγ
        exact ⟨β, hβ, fun _ ↦ h⟩
      · exact ⟨∅, h0, fun h ↦ (hγ h).elim⟩
  refine ⟨ZFSet.sep (fun l ↦ ∃ δ ∈ C, l ∉ δ ∧ ∀ j ∈ K, j ∈ l → j ∈ δ) K,
    sep_mem_of_definable (by zfdef) hK, ZFSet.sep_subset, fun γ hγ ↦ ?_, fun k hk l hl hkl ↦ ?_⟩
  · obtain ⟨δ, hδ, hγδ⟩ := hCc.2.1 γ hγ
    have hδO := hCc.1 hδ
    have hne : ∃ l, l ∈ K ∧ l ∉ δ := by
      obtain ⟨l, hl, h⟩ := hKu δ hδO
      exact ⟨l, hl, fun h' ↦ ZFSet.mem_asymm h h'⟩
    obtain ⟨l, ⟨hl, hlδ⟩, hmin⟩ := ZFSet.mem_wf.has_min {l | l ∈ K ∧ l ∉ δ} hne
    refine ⟨l, ZFSet.mem_sep.mpr ⟨hl, δ, hδ, hlδ, fun j hj hjl ↦ ?_⟩, ?_⟩
    · by_contra hjδ
      exact hmin j ⟨hj, hjδ⟩ hjl
    · rcases (ho.mem (hKO hl)).mem_trichotomous (ho.mem hδO) with h' | h' | h'
      · exact (hlδ h').elim
      · exact h' ▸ hγδ
      · exact (ho.mem (hKO hl)).isTransitive.mem_trans hγδ h'
  · obtain ⟨hl, δ, hδ, hlδ, h'⟩ := ZFSet.mem_sep.mp hl
    have hk := (ZFSet.mem_sep.mp hk).1
    obtain ⟨β, hβ, -, β', hβ', h''⟩ := (hCl δ hδ).2 k (h' k hk hkl)
    have hδO := hCc.1 hδ
    have hβδ := (ho.mem hδO).isTransitive.mem_trans hβ' hβ
    refine ⟨β', ?_, h'' hk⟩
    rcases (ho.mem (hKO hl)).mem_trichotomous (ho.mem hδO) with h' | h' | h'
    · exact (hlδ h').elim
    · exact h' ▸ hβδ
    · exact (ho.mem (hKO hl)).isTransitive.mem_trans hβδ h'

/-- **Antichains from chains.** If above each member of an unbounded set `C` there is an element of
`X` which is not below a member of `C`, then `X` has an unbounded antichain. -/
theorem exists_antichain_of_chain (hS : IsTreeOrder N S) (hSm : S ∈ N) (hX : X ∈ N)
    (hC : C ∈ N) (hCO : C ⊆ aleph1In N) (hCu : IsCofinalAleph1In N C)
    (h : ∀ c ∈ C, ∃ x ∈ X, ZFSet.pair c x ∈ S ∧ ∀ d ∈ C, ZFSet.pair x d ∉ S) :
    ∃ E ∈ N, E ⊆ X ∧ IsCofinalAleph1In N E ∧ IsFree S E := by
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hC hX
    (P := fun c x ↦ ZFSet.pair c x ∈ S ∧ ∀ d ∈ C, ZFSet.pair x d ∉ S) (by zfdef) h
  have hgi := isFunction_of_isFunc hgf
  have hgp {c} (hc : c ∈ C) : ZFSet.pair c (apply g c) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hc)
  obtain ⟨C', hC', hCC, hCu', hs⟩ := exists_spread hC hCO hCu (R := fun c β ↦ ZFSet.pair c β ∈ g)
    (by zfdef) fun c hc ↦ ⟨_, (hS.lt _ _ (hgs c hc).1).2, hgp hc⟩
  have hs {c d} (hc : c ∈ C') (hd : d ∈ C') (hcd : c ∈ d) : apply g c ∈ d := by
    obtain ⟨β, hβ, h⟩ := hs c hc d hd hcd
    exact apply_eq_of_mem hgi h ▸ hβ
  refine ⟨ZFSet.sep (fun x ↦ ∃ c ∈ C', ZFSet.pair c x ∈ g) X, sep_mem_of_definable (by zfdef) hX,
    ZFSet.sep_subset, fun γ hγ ↦ ?_, fun x hx y hy hxy ↦ ?_⟩
  · obtain ⟨c, hc, hγc⟩ := hCu' γ hγ
    have hc' := hCC hc
    have h1 := hS.lt _ _ (hgs c hc').1
    exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hgf hc', c, hc, hgp hc'⟩,
      (ho.mem h1.2).isTransitive.mem_trans hγc h1.1⟩
  · obtain ⟨-, c, hc, hx⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, d, hd, hy⟩ := ZFSet.mem_sep.mp hy
    obtain rfl := apply_eq_of_mem hgi hx
    obtain rfl := apply_eq_of_mem hgi hy
    have h1 := hgs c (hCC hc)
    have h2 := hgs d (hCC hd)
    rcases (ho.mem (hCO (hCC hc))).mem_trichotomous (ho.mem (hCO (hCC hd))) with h' | h' | h'
    · exact h1.2 d (hCC hd) (hS.pred _ _ _ hxy h2.1 (hs hc hd h'))
    · subst h'
      exact ZFSet.mem_irrefl _ (hS.lt _ _ hxy).1
    · have h3 := hs hd hc h'
      have h4 := (hS.lt _ _ hxy).1
      have h5 := (hS.lt _ _ h1.1).1
      exact ZFSet.mem_asymm h5 ((ho.mem (hCO (hCC hc))).isTransitive.mem_trans h4 h3)

/-- The large members of an unbounded set are unbounded. -/
theorem isCofinal_above {V γ : ZFSet.{u}} (hVO : V ⊆ aleph1In N) (hV : IsCofinalAleph1In N V)
    (hγ : γ ∈ aleph1In N) : IsCofinalAleph1In N (ZFSet.sep (fun v ↦ γ ∈ v) V) := by
  have ho := isOrdinal_aleph1In (M := N)
  intro δ hδ
  rcases (ho.mem hδ).mem_trichotomous (ho.mem hγ) with h | h | h
  · obtain ⟨v, hv, h'⟩ := hV γ hγ
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, h'⟩, (ho.mem (hVO hv)).isTransitive.mem_trans h h'⟩
  · obtain ⟨v, hv, h'⟩ := hV γ hγ
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, h'⟩, h ▸ h'⟩
  · obtain ⟨v, hv, h'⟩ := hV δ hδ
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, (ho.mem (hVO hv)).isTransitive.mem_trans h h'⟩, h'⟩

/-- The elements of `X` with unboundedly many successors in `X`. -/
@[expose] noncomputable def live (O S X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ γ ∈ O, ∃ x ∈ X, γ ∈ x ∧ ZFSet.pair t x ∈ S) X

/-- The set of live elements belongs to the model. -/
theorem live_mem (hSm : S ∈ N) (hX : X ∈ N) : live (aleph1In N) S X ∈ N :=
  sep_mem_of_definable (by have := aleph1In_mem (M := N); zfdef) hX

/-- If `X` has no unbounded antichain, then each unbounded subset of `X` has large live members. -/
theorem exists_live (hS : IsTreeOrder N S) (hSm : S ∈ N) (hX : X ∈ N)
    (ha : ∀ E ∈ N, E ⊆ X → IsCofinalAleph1In N E → ¬ IsFree S E) {V : ZFSet.{u}} (hV : V ∈ N)
    (hVX : V ⊆ X) (hXO : X ⊆ aleph1In N) (hVu : IsCofinalAleph1In N V) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph1In N) : ∃ v ∈ V, γ ∈ v ∧ v ∈ live (aleph1In N) S X := by
  have ho := isOrdinal_aleph1In (M := N)
  have hO := aleph1In_mem (M := N)
  have hγN := trans hO hγ
  by_contra! hno
  let V' := ZFSet.sep (fun v ↦ γ ∈ v) V
  have hV' : V' ∈ N := sep_mem_of_definable (by zfdef) hV
  have hVV : V' ⊆ V := ZFSet.sep_subset
  obtain ⟨K, hK, hKV, hKu, h⟩ := exists_spread hV' (fun _ h ↦ hXO (hVX (hVV h)))
    (isCofinal_above (fun _ h ↦ hXO (hVX h)) hVu hγ)
    (R := fun v β ↦ ∀ x ∈ X, β ∈ x → ZFSet.pair v x ∉ S) (by zfdef) fun v hv ↦ by
      obtain ⟨hv, h⟩ := ZFSet.mem_sep.mp hv
      by_contra! h'
      exact hno v hv h (ZFSet.mem_sep.mpr ⟨hVX hv, h'⟩)
  refine ha K hK (fun _ h ↦ hVX (hVV (hKV h))) hKu fun x hx y hy hxy ↦ ?_
  obtain ⟨β, hβ, h⟩ := h x hx y hy (hS.lt _ _ hxy).1
  exact h y (hVX (hVV (hKV hy))) hβ hxy

/-- The element `z` is the least element of `Z` which is not in the ordinal `x`. -/
@[expose] def IsNext (Z x z : ZFSet.{u}) : Prop := z ∈ Z ∧ z ∉ x ∧ ∀ v ∈ Z, v ∈ z → v ∈ x

/-- The order on `O` in which each `x` stands for the least element of `Z` which is not in `x`. -/
@[expose] noncomputable def fill (O S Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ ∃ z ∈ Z, ∃ w ∈ Z, IsNext Z x z ∧ IsNext Z y w ∧
    (z = w ∧ x ∈ y ∨ ZFSet.pair z w ∈ S)) O O

section Fill

variable {Z x y z w : ZFSet.{u}}

/-- The order belongs to the model. -/
theorem fill_mem (hSm : S ∈ N) (hZ : Z ∈ N) : fill (aleph1In N) S Z ∈ N :=
  pairSep_mem (by unfold IsNext; zfdef) aleph1In_mem aleph1In_mem

private theorem exists_isNext (hZu : IsCofinalAleph1In N Z)
    (hx : x ∈ aleph1In N) : ∃ z, IsNext Z x z := by
  have hne : ∃ l, l ∈ Z ∧ l ∉ x := by
    obtain ⟨l, hl, h⟩ := hZu x hx
    exact ⟨l, hl, fun h' ↦ ZFSet.mem_asymm h h'⟩
  obtain ⟨l, ⟨hl, hlδ⟩, hmin⟩ := ZFSet.mem_wf.has_min {l | l ∈ Z ∧ l ∉ x} hne
  refine ⟨l, hl, hlδ, fun j hj hjl ↦ ?_⟩
  by_contra hjδ
  exact hmin j ⟨hj, hjδ⟩ hjl

private theorem IsNext.unique (hZO : Z ⊆ aleph1In N) (hz : IsNext Z x z) (hw : IsNext Z x w) :
    z = w := by
  have ho := isOrdinal_aleph1In (M := N)
  rcases (ho.mem (hZO hz.1)).mem_trichotomous (ho.mem (hZO hw.1)) with h | h | h
  · exact (hz.2.1 (hw.2.2 z hz.1 h)).elim
  · exact h
  · exact (hw.2.1 (hz.2.2 w hw.1 h)).elim

private theorem mem_fill (hZO : Z ⊆ aleph1In N) (hx : x ∈ aleph1In N) (hy : y ∈ aleph1In N)
    (hz : IsNext Z x z) (hw : IsNext Z y w) : ZFSet.pair x y ∈ fill (aleph1In N) S Z ↔
      z = w ∧ x ∈ y ∨ ZFSet.pair z w ∈ S := by
  refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, z', _, w', _, h1, h2, h⟩ ↦ ?_, fun h ↦
    ⟨x, hx, y, hy, rfl, z, hz.1, w, hw.1, hz, hw, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain rfl := hz.unique hZO h1
  obtain rfl := hw.unique hZO h2
  exact h

private theorem IsNext.mem_of_mem (hZO : Z ⊆ aleph1In N) (hx : x ∈ aleph1In N)
    (hy : y ∈ aleph1In N) (hz : IsNext Z x z) (hw : IsNext Z y w) (h : z ∈ w) : x ∈ y := by
  have ho := isOrdinal_aleph1In (M := N)
  have hzy := hw.2.2 z hz.1 h
  rcases (ho.mem hx).mem_trichotomous (ho.mem (hZO hz.1)) with h' | h' | h'
  · exact (ho.mem hy).isTransitive.mem_trans h' hzy
  · exact h' ▸ hzy
  · exact (hz.2.1 h').elim

/-- The representatives of the members of an unbounded set. -/
private theorem exists_image (hZ : Z ∈ N) (hZO : Z ⊆ aleph1In N) (hZu : IsCofinalAleph1In N Z)
    {A : ZFSet.{u}} (hA : A ∈ N) (hAO : A ⊆ aleph1In N) (hAu : IsCofinalAleph1In N A) :
    ∃ P ∈ N, P ⊆ Z ∧ IsCofinalAleph1In N P ∧ ∀ z, z ∈ P ↔ ∃ x ∈ A, IsNext Z x z := by
  have ho := isOrdinal_aleph1In (M := N)
  refine ⟨ZFSet.sep (fun z ↦ ∃ x ∈ A, IsNext Z x z) Z,
    sep_mem_of_definable (by unfold IsNext; zfdef) hZ, ZFSet.sep_subset, fun γ hγ ↦ ?_,
    fun z ↦ ZFSet.mem_sep.trans ⟨fun h ↦ h.2, fun ⟨x, hx, h⟩ ↦ ⟨h.1, x, hx, h⟩⟩⟩
  obtain ⟨x, hx, hγx⟩ := hAu γ hγ
  obtain ⟨z, hz⟩ := exists_isNext hZu (hAO hx)
  refine ⟨z, ZFSet.mem_sep.mpr ⟨hz.1, x, hx, hz⟩, ?_⟩
  rcases (ho.mem (hAO hx)).mem_trichotomous (ho.mem (hZO hz.1)) with h' | h' | h'
  · exact (ho.mem (hZO hz.1)).isTransitive.mem_trans hγx h'
  · exact h' ▸ hγx
  · exact (hz.2.1 h').elim

/-- An unbounded chain of the order gives an unbounded chain in `Z`. -/
private theorem exists_chain_of_fill (hZ : Z ∈ N) (hZO : Z ⊆ aleph1In N)
    (hZu : IsCofinalAleph1In N Z) {A : ZFSet.{u}} (hA : A ∈ N) (hAO : A ⊆ aleph1In N)
    (hAu : IsCofinalAleph1In N A) (h : IsLinked (fill (aleph1In N) S Z) A) :
    ∃ P ∈ N, P ⊆ Z ∧ IsCofinalAleph1In N P ∧ IsLinked S P := by
  obtain ⟨P, hP, hPZ, hPu, hPm⟩ := exists_image hZ hZO hZu hA hAO hAu
  refine ⟨P, hP, hPZ, hPu, fun z hz w hw hzw ↦ ?_⟩
  obtain ⟨x, hx, hxz⟩ := (hPm z).mp hz
  obtain ⟨y, hy, hyw⟩ := (hPm w).mp hw
  have hxy := hxz.mem_of_mem hZO (hAO hx) (hAO hy) hyw hzw
  refine ((mem_fill hZO (hAO hx) (hAO hy) hxz hyw).mp (h x hx y hy hxy)).resolve_left fun h ↦ ?_
  exact ZFSet.mem_irrefl w (h.1 ▸ hzw)

/-- An unbounded antichain of the order gives an unbounded antichain in `Z`. -/
private theorem exists_free_of_fill (hZ : Z ∈ N) (hZO : Z ⊆ aleph1In N)
    (hZu : IsCofinalAleph1In N Z) {A : ZFSet.{u}} (hA : A ∈ N) (hAO : A ⊆ aleph1In N)
    (hAu : IsCofinalAleph1In N A) (h : IsFree (fill (aleph1In N) S Z) A) :
    ∃ P ∈ N, P ⊆ Z ∧ IsCofinalAleph1In N P ∧ IsFree S P := by
  obtain ⟨P, hP, hPZ, hPu, hPm⟩ := exists_image hZ hZO hZu hA hAO hAu
  refine ⟨P, hP, hPZ, hPu, fun z hz w hw hzw ↦ ?_⟩
  obtain ⟨x, hx, hxz⟩ := (hPm z).mp hz
  obtain ⟨y, hy, hyw⟩ := (hPm w).mp hw
  exact h x hx y hy ((mem_fill hZO (hAO hx) (hAO hy) hxz hyw).mpr (.inr hzw))

end Fill

/-- The live elements are unbounded. -/
theorem isCofinal_live (hS : IsTreeOrder N S) (hSm : S ∈ N) (hX : X ∈ N) (hXO : X ⊆ aleph1In N)
    (hXu : IsCofinalAleph1In N X)
    (ha : ∀ E ∈ N, E ⊆ X → IsCofinalAleph1In N E → ¬ IsFree S E) :
    IsCofinalAleph1In N (live (aleph1In N) S X) := fun _ hγ ↦
  let ⟨v, _, h1, h2⟩ := exists_live hS hSm hX ha hX (fun _ h ↦ h) hXO hXu hγ
  ⟨v, h2, h1⟩

/-- Live elements have large live successors. -/
theorem exists_live_above (hS : IsTreeOrder N S) (hSm : S ∈ N) (hX : X ∈ N)
    (hXO : X ⊆ aleph1In N) (ha : ∀ E ∈ N, E ⊆ X → IsCofinalAleph1In N E → ¬ IsFree S E)
    {t γ : ZFSet.{u}} (ht : t ∈ live (aleph1In N) S X) (hγ : γ ∈ aleph1In N) :
    ∃ v ∈ live (aleph1In N) S X, γ ∈ v ∧ ZFSet.pair t v ∈ S := by
  obtain ⟨htX, ht⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨v, hv, h1, h2⟩ := exists_live hS hSm hX ha
    (V := ZFSet.sep (fun x ↦ ZFSet.pair t x ∈ S) X) (sep_mem_of_definable (by
      have := trans hX htX; zfdef) hX) ZFSet.sep_subset hXO (fun δ hδ ↦ by
        obtain ⟨x, hx, h1, h2⟩ := ht δ hδ
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, h2⟩, h1⟩) hγ
  exact ⟨v, h2, h1, (ZFSet.mem_sep.mp hv).2⟩

/-- **The Souslin order of the live elements.** -/
theorem isSouslinOrder_fill (hS : IsTreeOrder N S) (hSm : S ∈ N) (hX : X ∈ N)
    (hXO : X ⊆ aleph1In N) (hXu : IsCofinalAleph1In N X)
    (ha : ∀ E ∈ N, E ⊆ X → IsCofinalAleph1In N E → ¬ IsFree S E) (hc : NoChain N S X) :
    IsSouslinOrder N (aleph1In N) (fill (aleph1In N) S (live (aleph1In N) S X)) := by
  have ho := isOrdinal_aleph1In (M := N)
  set Z := live (aleph1In N) S X with hZe
  have hZ : Z ∈ N := live_mem hSm hX
  have hZX : Z ⊆ X := ZFSet.sep_subset
  have hZO : Z ⊆ aleph1In N := fun _ h ↦ hXO (hZX h)
  have hZu : IsCofinalAleph1In N Z := isCofinal_live hS hSm hX hXO hXu ha
  have hn {x} (hx : x ∈ aleph1In N) := exists_isNext hZu hx
  refine ⟨fun a ha ↦ ?_, fun x hx y hy z hz h1 h2 ↦ ?_, fun x hx y hy z hz h1 h2 hxy ↦ ?_,
    fun x hx γ hγ ↦ ?_, fun A hA hAO hAu ↦ ?_, fun A hA hAO hAu ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl, z, -, w, -, hz, hw, h⟩ := ZFSet.mem_pairSep.mp ha
    refine ⟨x, hx, y, hy, rfl, h.elim (fun h ↦ h.2) fun h ↦ ?_⟩
    exact hz.mem_of_mem hZO hx hy hw (hS.lt _ _ h).1
  · obtain ⟨a, ha⟩ := hn hx
    obtain ⟨b, hb⟩ := hn hy
    obtain ⟨c, hc⟩ := hn hz
    refine (mem_fill hZO hx hz ha hc).mpr ?_
    rcases (mem_fill hZO hx hy ha hb).mp h1 with ⟨rfl, h1⟩ | h1 <;>
      rcases (mem_fill hZO hy hz hb hc).mp h2 with ⟨rfl, h2⟩ | h2
    · exact .inl ⟨rfl, (ho.mem hz).isTransitive.mem_trans h1 h2⟩
    · exact .inr h2
    · exact .inr h1
    · exact .inr (hS.trans _ _ _ h1 h2)
  · obtain ⟨a, ha⟩ := hn hx
    obtain ⟨b, hb⟩ := hn hy
    obtain ⟨c, hc⟩ := hn hz
    refine (mem_fill hZO hx hy ha hb).mpr ?_
    by_cases hab : a = b
    · exact .inl ⟨hab, hxy⟩
    refine .inr ?_
    have hab' : a ∈ b := by
      rcases (ho.mem (hZO ha.1)).mem_trichotomous (ho.mem (hZO hb.1)) with h | h | h
      · exact h
      · exact (hab h).elim
      · exact (ZFSet.mem_asymm hxy (hb.mem_of_mem hZO hy hx ha h)).elim
    rcases (mem_fill hZO hx hz ha hc).mp h1 with ⟨rfl, h1⟩ | h1 <;>
      rcases (mem_fill hZO hy hz hb hc).mp h2 with ⟨rfl, h2⟩ | h2
    · exact (hab rfl).elim
    · exact (ZFSet.mem_asymm hab' (hS.lt _ _ h2).1).elim
    · exact h1
    · exact hS.pred _ _ _ h1 h2 hab'
  · obtain ⟨z, hz⟩ := hn hx
    obtain ⟨v, hv, hγv, hzv⟩ := exists_live_above hS hSm hX hXO ha hz.1 hγ
    refine ⟨v, hZO hv, hγv, (mem_fill hZO hx (hZO hv) hz ⟨hv, ZFSet.mem_irrefl v,
      fun _ _ h ↦ h⟩).mpr (.inr hzv)⟩
  · by_contra! h
    obtain ⟨P, hP, hPZ, hPu, hPS⟩ := exists_chain_of_fill hZ hZO hZu hA hAO hAu h
    exact hc P hP (fun _ h ↦ hZX (hPZ h)) hPS hPu
  · by_contra! h
    obtain ⟨P, hP, hPZ, hPu, hPS⟩ := exists_free_of_fill hZ hZO hZu hA hAO hAu h
    exact ha P hP (fun _ h ↦ hZX (hPZ h)) hPu hPS

/-- **Antichains in larger models.** If a larger model with the same `ω₁` does not regard the order
of the live elements as a Souslin order, then it has an unbounded antichain of live elements. -/
theorem exists_antichain_of_not_isSouslinOrder {N' : Set ZFSet.{u}} [TransitiveModel N']
    (hNN : N ⊆ N') (h1 : aleph1In N' = aleph1In N) (hS : IsTreeOrder N S) (hSm : S ∈ N)
    (hX : X ∈ N) (hXO : X ⊆ aleph1In N) (hXu : IsCofinalAleph1In N X)
    (ha : ∀ E ∈ N, E ⊆ X → IsCofinalAleph1In N E → ¬ IsFree S E) (hc : NoChain N S X)
    (hd : ¬ IsSouslinOrder N' (aleph1In N) (fill (aleph1In N) S (live (aleph1In N) S X))) :
    ∃ E ∈ N', E ⊆ live (aleph1In N) S X ∧ IsCofinalAleph1In N' E ∧ IsFree S E := by
  have h := isSouslinOrder_fill hS hSm hX hXO hXu ha hc
  have hZ : live (aleph1In N) S X ∈ N := live_mem hSm hX
  have hZu := isCofinal_live hS hSm hX hXO hXu ha
  have hZO : live (aleph1In N) S X ⊆ aleph1In N := fun _ h ↦ hXO (ZFSet.sep_subset h)
  have hS' : IsTreeOrder N' S := ⟨fun x y h ↦ h1 ▸ hS.lt x y h, hS.trans, hS.pred⟩
  have hZu' : IsCofinalAleph1In N' (live (aleph1In N) S X) := by
    unfold IsCofinalAleph1In at hZu ⊢
    rwa [h1]
  have hZO' : live (aleph1In N) S X ⊆ aleph1In N' := h1.symm ▸ hZO
  by_contra hno
  refine hd ⟨h.lt, h.trans, h.pred, h.above, fun A hA hAO hAu ↦ ?_, fun A hA hAO hAu ↦ ?_⟩
  · by_contra! hl
    obtain ⟨P, hP, hPZ, hPu, hPS⟩ := exists_chain_of_fill (N := N') (S := S) (hNN hZ) hZO' hZu' hA
      (h1.symm ▸ hAO) (by unfold IsCofinalAleph1In; rwa [h1]) (h1.symm ▸ hl)
    refine hno (exists_antichain_of_chain hS' (hNN hSm) (hNN hZ) hP (fun _ h ↦ hZO' (hPZ h)) hPu
      fun c hcP ↦ ?_)
    by_contra! h'
    -- the live successors of `c` would be a chain of the smaller model
    have hcZ := hPZ hcP
    refine hc (ZFSet.sep (fun x ↦ ZFSet.pair c x ∈ S) (live (aleph1In N) S X))
      (sep_mem_of_definable (by have := trans hZ hcZ; zfdef) hZ)
      (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)) (fun x hx y hy hxy ↦ ?_) fun γ hγ ↦ ?_
    · obtain ⟨hx, hcx⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨hy, hcy⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨d, hd, hxd⟩ := h' x hx hcx
      obtain ⟨e, he, hye⟩ := h' y hy hcy
      have ho := isOrdinal_aleph1In (M := N)
      rcases (ho.mem (hZO (hPZ hd))).mem_trichotomous (ho.mem (hZO (hPZ he))) with h | h | h
      · exact hS.pred _ _ _ (hS.trans _ _ _ hxd (hPS d hd e he h)) hye hxy
      · exact hS.pred _ _ _ (h ▸ hxd) hye hxy
      · exact hS.pred _ _ _ hxd (hS.trans _ _ _ hye (hPS e he d hd h)) hxy
    · obtain ⟨v, hv, h2, h3⟩ := exists_live_above hS hSm hX hXO ha hcZ hγ
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, h3⟩, h2⟩
  · by_contra! hl
    exact hno (exists_free_of_fill (N := N') (S := S) (hNN hZ) hZO' hZu' hA
      (h1.symm ▸ hAO) (by unfold IsCofinalAleph1In; rwa [h1]) (h1.symm ▸ hl))

assert_standard_axioms exists_antichain_of_not_isSouslinOrder

end TopologyByExample.Forcing.PnRows
