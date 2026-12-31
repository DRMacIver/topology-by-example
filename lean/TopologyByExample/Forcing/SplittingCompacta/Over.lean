/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.SplittingCompacta.NamedExtension
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Splitting reals with supports over a ground model

The relation of support in a generic extension is closed under transformations of the supported
sets which belong to the ground model. This file records this property together with the assumption
on splitting reals with supports. It is used for further extensions by a tree of the ground model.

An extension with countable supports has both properties as soon as it has enough reals such that a
real splits the sets read off from names whose conditions have supports not containing its index.
These sets need not belong to a submodel, so this applies to iterations for which the extensions by
part of the coordinates are not available. A second version uses submodels given by supports.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

/-- The pairs of members of `o` related by `h` to a member of `E`. -/
@[expose] def pullback (o h E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ d ∈ E, ZFSet.pair e d ∈ h) (ZFSet.prod o o)

/-- The model `V` has at least `𝔠` splitting reals with countable supports, and the relation of
support is closed under transformations which belong to `M`. -/
@[expose] def SplittingOver (M V : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel V] : Prop :=
  ∃ κ ∈ V, ∃ r ∈ V, ∃ N ∈ V, HasInjectionIn V (powersetIn V ZFSet.omega) κ ∧
    (∀ E ∈ V, IsRel (aleph1In V) E → IsCountableIn V E →
      ∃ A ∈ V, A ⊆ κ ∧ IsCountableIn V A ∧ ZFSet.pair A E ∈ N) ∧
    SplittingIn V ZFSet.omega (aleph1In V) κ r N ∧ SequenceIn V (aleph1In V) κ N ∧
    ∀ A E, ZFSet.pair A E ∈ N → ∀ h ∈ M,
      h ⊆ ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M))
        (ZFSet.prod (aleph1In M) (aleph1In M)) →
      ZFSet.pair A (pullback (aleph1In M) h E) ∈ N

theorem SplittingOver.supportedSplittingIn {M V : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel V] (h : SplittingOver M V) : SupportedSplittingIn V :=
  let ⟨κ, hκ, r, hr, N, hN, h₁, h₂, h₃, h₄, _⟩ := h
  ⟨κ, hκ, r, hr, N, hN, h₁, h₂, h₃, h₄⟩

namespace Supports

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {P κ s g : ZFSet.{u}}

/-- A transformation in the ground model does not change the support. -/
private theorem transform (H : Supports M V P κ s g) {S E h : ZFSet.{u}} (hh : h ∈ M)
    (hE : SupportedBy M P κ s g S E) (hEr : E ⊆ ZFSet.prod (aleph1In M) (aleph1In M)) :
    SupportedBy M P κ s g S (pullback (aleph1In M) h E) := by
  obtain ⟨F, hF, hFs, hFE⟩ := hE
  have ho : aleph1In M ∈ M := aleph1In_mem
  have hP := H.P_mem
  have hO := prod_mem ho ho
  have hD := prod_mem hO hP
  obtain ⟨hFM, hFO⟩ := (mem_powersetIn hD).mp hF
  let F' := ZFSet.sep (fun z ↦ ∃ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∃ p ∈ P,
    z = ZFSet.pair e p ∧ ∃ d ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair e d ∈ h ∧
      ZFSet.pair d p ∈ F) (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) P)
  have hF' {e p : ZFSet.{u}} : ZFSet.pair e p ∈ F' ↔
      e ∈ ZFSet.prod (aleph1In M) (aleph1In M) ∧ ∃ d ∈ ZFSet.prod (aleph1In M) (aleph1In M),
        ZFSet.pair e d ∈ h ∧ ZFSet.pair d p ∈ F := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, e', he, p', -, he', hd⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨he, hd⟩
    · rintro ⟨he, d, hd, h₁, h₂⟩
      have hp := (ZFSet.pair_mem_prod.mp (hFO h₂)).2
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨he, hp⟩, e, he, p, hp, rfl, d, hd, h₁, h₂⟩
  refine ⟨F', (mem_powersetIn hD).mpr ⟨sep_mem_of_definable (by zfdef) hD, ZFSet.sep_subset⟩,
    fun e _ p hp hep c hc hpc ↦ ?_, fun e he ↦ ?_⟩
  · obtain ⟨-, d, hd, -, hdp⟩ := hF'.mp hep
    exact hFs d hd p hp hdp c hc hpc
  · rw [pullback, ZFSet.mem_sep, and_iff_right he]
    constructor
    · rintro ⟨d, hd, hed⟩
      obtain ⟨p, hp, hdp⟩ := (hFE d (hEr hd)).mp hd
      exact ⟨p, hp, hF'.mpr ⟨he, d, hEr hd, hed, hdp⟩⟩
    · rintro ⟨p, hp, hep⟩
      obtain ⟨-, d, hd, hed, hdp⟩ := hF'.mp hep
      exact ⟨d, (hFE d hd).mpr ⟨p, hp, hdp⟩, hed⟩

/-- The family `r` splits with supports given by the conditions in names. -/
@[expose] def Family (M V : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel V]
    (P κ s g r : ZFSet.{u}) : Prop :=
  ∃ N ∈ V, HasSupportsIn V ZFSet.omega (aleph1In V) κ r N ∧ ∀ S E,
    ZFSet.pair S E ∈ N ↔ S ∈ cntSubsetsIn M κ ∧ E ∈ V ∧
      E ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧ SupportedBy M P κ s g S E

/-- The splitting criterion on names suffices for the support relation. -/
private theorem family_of_names (H : Supports M V P κ s g) {r : ZFSet.{u}}
    (hκ : ∃ i, i ∈ κ)
    (hsplit : ∀ W ∈ cntSubsetsIn M κ,
      let N := powersetIn M (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) P)
      let Within F := ∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ p ∈ P, ZFSet.pair e p ∈ F →
        ∀ c ∈ cntSubsetsIn M κ, ZFSet.pair p c ∈ s → c ⊆ W
      ∀ X ∈ N, ∀ L ∈ N, ∀ Y ∈ N, Within X → Within L → Within Y → ∀ i ∈ κ, i ∉ W →
        ∀ j ∈ aleph1In M, ∀ γ ∈ aleph1In M, ∀ δ ∈ aleph1In M,
          SplitsAt ZFSet.omega r i (reading (aleph1In M) g X) (reading (aleph1In M) g L)
            (reading (aleph1In M) g Y) j γ δ) :
    Family M V P κ s g r := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨N, hN, hNm⟩ := H.exists_relation
  have hint {Z δ : ZFSet.{u}} (hZ : Z ∈ V) (hδ : δ ∈ aleph1In M) : Z ∩ ZFSet.prod δ δ ∈ V :=
    have := H.sub (trans ho hδ)
    inter_mem hZ (prod_mem this this)
  refine ⟨N, hN, ⟨?_, ?_, ?_⟩, hNm⟩
  · intro E hE hEr hEc
    rw [H.aleph, isRel_iff_subset] at hEr
    obtain ⟨β, hβ, hβE⟩ := exists_bound (V := V)
      (R := fun z η ↦ ∃ x ∈ η, ∃ y ∈ η, z = ZFSet.pair x y) (by zfdef) hE hEc (by
        intro z hz
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hEr hz)
        rw [← H.aleph] at hx hy
        obtain ⟨γ, hγ, h₁, h₂⟩ := exists_mem_aleph1In_above hx hy
        exact ⟨γ, hγ, x, h₁, y, h₂, rfl⟩)
    rw [H.aleph] at hβ
    obtain ⟨a, -, -, h⟩ := H.exists_stage hκ hE hEr
    obtain ⟨δ, hδ, hβδ, -, A, hA, hAE, -⟩ := h _ (H.sub (idFunc_mem ho))
      (isBijection_idFunc _).2.1 β hβ
    have hδo := (isOrdinal_aleph1In.mem hδ).isTransitive
    have he : E ∩ ZFSet.prod δ δ = E := by
      ext z
      refine ZFSet.mem_inter.trans (and_iff_left_of_imp fun hz ↦ ?_)
      obtain ⟨η, hη, x, hx, y, hy, rfl⟩ := hβE z hz
      have hηδ := hδo _ hβδ hη
      exact ZFSet.pair_mem_prod.mpr ⟨hδo _ hηδ hx, hδo _ hηδ hy⟩
    rw [he] at hAE
    obtain ⟨hAM, hAκ, f, hf, hfi⟩ := (mem_cntSubsetsIn H.κ_mem).mp hA
    exact ⟨A, H.sub hAM, hAκ, ⟨f, H.sub hf, hfi⟩, (hNm _ _).mpr ⟨hA, hE, hEr, hAE⟩⟩
  · intro A _ B _ C _ X _ L _ Y _ hA hB hC i hi hiA hiB hiC j hj γ hγ δ hδ hinf
    obtain ⟨hA, -, hX, hAX⟩ := (hNm _ _).mp hA
    obtain ⟨hB, -, hL, hBL⟩ := (hNm _ _).mp hB
    obtain ⟨hC, -, hY, hCY⟩ := (hNm _ _).mp hC
    have hκM := H.κ_mem
    have hW : A ∪ B ∪ C ∈ cntSubsetsIn M κ := by
      rw [mem_cntSubsetsIn hκM] at hA hB hC ⊢
      refine ⟨union_mem (union_mem hA.1 hB.1) hC.1, fun x hx ↦ ?_, isCountableIn_union
        (union_mem hA.1 hB.1) hC.1 (isCountableIn_union hA.1 hB.1 hA.2.2 hB.2.2) hC.2.2⟩
      rcases ZFSet.mem_union.mp hx with hx | hx
      · exact (ZFSet.mem_union.mp hx).elim (hA.2.1 ·) (hB.2.1 ·)
      · exact hC.2.1 hx
    have hiW : i ∉ A ∪ B ∪ C := fun h ↦ (ZFSet.mem_union.mp h).elim
      (fun h ↦ (ZFSet.mem_union.mp h).elim hiA hiB) hiC
    obtain ⟨F₁, hF₁, hs₁, rfl⟩ := eq_reading hX hAX (S' := A ∪ B ∪ C) fun x hx ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hx)))
    obtain ⟨F₂, hF₂, hs₂, rfl⟩ := eq_reading hL hBL (S' := A ∪ B ∪ C) fun x hx ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hx)))
    obtain ⟨F₃, hF₃, hs₃, rfl⟩ := eq_reading hY hCY (S' := A ∪ B ∪ C) fun x hx ↦
      ZFSet.mem_union.mpr (.inr hx)
    rw [H.aleph] at hj hγ hδ
    exact hsplit _ hW F₁ hF₁ F₂ hF₂ F₃ hF₃ hs₁ hs₂ hs₃ i hi hiW j hj γ hγ δ hδ hinf
  · intro Z hZ hZr
    rw [H.aleph] at hZr ⊢
    obtain ⟨a, ha, haf, h⟩ := H.exists_stage hκ hZ (isRel_iff_subset.mp hZr)
    refine ⟨a, H.sub ha, haf, fun f hf hff ↦ ?_⟩
    obtain ⟨δ, hδ, h0, hcl, A, hA, hAE, hAa⟩ := h f hf hff _
      (omega_subset_aleph1In (zfNat_mem_omega 0))
    have hsub : Z ∩ ZFSet.prod δ δ ⊆ ZFSet.prod (aleph1In M) (aleph1In M) := fun z hz ↦
      isRel_iff_subset.mp hZr (ZFSet.mem_inter.mp hz).1
    refine ⟨δ, hδ, ⟨_, h0⟩, hcl, A, H.sub ((mem_cntSubsetsIn H.κ_mem).mp hA).1, _, hint hZ hδ,
      (hNm _ _).mpr ⟨hA, hint hZ hδ, hsub, hAE⟩, isRel_iff_subset.mpr hsub, hAa,
      fun u hu v hv ↦ ?_⟩
    rw [ZFSet.mem_inter]
    exact and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩)

/-- If there are at least `𝔠` reals in this family, it witnesses splitting over the ground. -/
theorem splittingOver_of_family (H : Supports M V P κ s g) {r : ZFSet.{u}} (hr : r ∈ V)
    (hc : HasInjectionIn V (powersetIn V ZFSet.omega) κ) (h : Family M V P κ s g r) :
    SplittingOver M V := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨N, hN, ⟨h₁, h₂, h₃⟩, hNm⟩ := h
  refine ⟨κ, H.sub H.κ_mem, r, hr, N, hN, hc, h₁, h₂, h₃, ?_⟩
  · intro A E hAE h hh hho
    obtain ⟨hA, hE, hEr, hAE⟩ := (hNm _ _).mp hAE
    exact (hNm _ _).mpr ⟨hA, sep_mem_of_definable (by
      have := H.sub hh
      zfdef) (H.sub (prod_mem ho ho)), ZFSet.sep_subset, H.transform hh hAE hEr⟩

private theorem inhabited_index (hc : HasInjectionIn V (powersetIn V ZFSet.omega) κ) :
    ∃ i, i ∈ κ := by
  obtain ⟨f, -, hf, -⟩ := hc
  exact ⟨_, apply_mem_codomain hf ((mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩)⟩

/-- If the rows of `r` split the infinite sets read off from names with supports not containing
their index, and there are enough rows, then the extension splits with supports over the ground
model. -/
theorem splittingOver_of_names (H : Supports M V P κ s g) {r : ZFSet.{u}} (hr : r ∈ V)
    (hc : HasInjectionIn V (powersetIn V ZFSet.omega) κ)
    (hsplit : ∀ W ∈ cntSubsetsIn M κ,
      let N := powersetIn M (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) P)
      let Within F := ∀ e ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ p ∈ P, ZFSet.pair e p ∈ F →
        ∀ c ∈ cntSubsetsIn M κ, ZFSet.pair p c ∈ s → c ⊆ W
      ∀ X ∈ N, ∀ L ∈ N, ∀ Y ∈ N, Within X → Within L → Within Y → ∀ i ∈ κ, i ∉ W →
        ∀ j ∈ aleph1In M, ∀ γ ∈ aleph1In M, ∀ δ ∈ aleph1In M,
          SplitsAt ZFSet.omega r i (reading (aleph1In M) g X) (reading (aleph1In M) g L)
            (reading (aleph1In M) g Y) j γ δ) :
    SplittingOver M V :=
  H.splittingOver_of_family hr hc (H.family_of_names (inhabited_index hc) hsplit)

/-- Splitting the infinite sets of the submodels given by supports suffices at every
nonempty index set. -/
theorem family (H : Supports M V P κ s g) {r : ZFSet.{u}} (hκ : ∃ i, i ∈ κ)
    (hsplit : ∀ W ∈ cntSubsetsIn M κ, ∃ N : Set ZFSet.{u}, ∃ _ : TransitiveModel N, M ⊆ N ∧
      (∃ G ∈ N, ∀ p, p ∈ G ↔ p ∈ g ∧ p ∈ P ∧ apply s p ⊆ W) ∧
      ∀ D ∈ N, D ⊆ ZFSet.omega → (∀ m ∈ ZFSet.omega, ∃ n ∈ D, m ∈ n) → ∀ i ∈ κ, i ∉ W →
        ∀ m ∈ ZFSet.omega, (∃ n ∈ D, m ∈ n ∧ ZFSet.pair i n ∈ r) ∧
          ∃ n ∈ D, m ∈ n ∧ ZFSet.pair i n ∉ r) :
    Family M V P κ s g r := by
  have ho : aleph1In M ∈ M := aleph1In_mem
  refine H.family_of_names hκ ?_
  intro W hW N₀ Within X hX L hL Y hY hXW hLW hYW i hi hiW j hj γ hγ δ hδ hinf
  obtain ⟨N', _, hMN, ⟨G, hG, hGm⟩, h⟩ := hsplit _ hW
  have hmem {F : ZFSet.{u}} (hF : F ∈ N₀) (hFW : Within F) : reading (aleph1In M) g F ∈ N' :=
    H.mem_of_supportedBy hMN (fun _ h ↦ h) hG hGm ZFSet.sep_subset
      ⟨F, hF, hFW, fun e he ↦ ZFSet.mem_sep.trans (and_iff_right he)⟩
  have hXN := hmem hX hXW
  have hLN := hmem hL hLW
  have hYN := hmem hY hYW
  have hjN := hMN (trans ho hj)
  have hγN := hMN (trans ho hγ)
  have hδN := hMN (trans ho hδ)
  let D := ZFSet.sep (DiffAt (reading (aleph1In M) g X) (reading (aleph1In M) g L)
    (reading (aleph1In M) g Y) j γ δ) ZFSet.omega
  have hD : D ∈ N' := sep_mem_of_definable (by unfold DiffAt; zfdef) omega_mem
  intro m hm
  obtain ⟨⟨n, hn, hmn, h₁⟩, n', hn', hmn', h₂⟩ := h D hD ZFSet.sep_subset (fun m hm ↦ by
    obtain ⟨n, hn, hmn, h⟩ := hinf m hm
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, h⟩, hmn⟩) i hi hiW m hm
  obtain ⟨hn, hd⟩ := ZFSet.mem_sep.mp hn
  obtain ⟨hn', hd'⟩ := ZFSet.mem_sep.mp hn'
  exact ⟨⟨n, hn, hmn, hd, h₁⟩, n', hn', hmn', hd', h₂⟩

/-- If the rows of `r` split the infinite sets of the submodels given
by supports not containing their index, and there are enough rows, then the extension splits
with supports over the ground model. -/
theorem splittingOver (H : Supports M V P κ s g) {r : ZFSet.{u}} (hr : r ∈ V)
    (hc : HasInjectionIn V (powersetIn V ZFSet.omega) κ)
    (hsplit : ∀ W ∈ cntSubsetsIn M κ, ∃ N : Set ZFSet.{u}, ∃ _ : TransitiveModel N, M ⊆ N ∧
      (∃ G ∈ N, ∀ p, p ∈ G ↔ p ∈ g ∧ p ∈ P ∧ apply s p ⊆ W) ∧
      ∀ D ∈ N, D ⊆ ZFSet.omega → (∀ m ∈ ZFSet.omega, ∃ n ∈ D, m ∈ n) → ∀ i ∈ κ, i ∉ W →
        ∀ m ∈ ZFSet.omega, (∃ n ∈ D, m ∈ n ∧ ZFSet.pair i n ∈ r) ∧
          ∃ n ∈ D, m ∈ n ∧ ZFSet.pair i n ∉ r) :
    SplittingOver M V :=
  H.splittingOver_of_family hr hc (H.family (inhabited_index hc) hsplit)

end Supports

end TopologyByExample.Forcing.SplittingCompacta
