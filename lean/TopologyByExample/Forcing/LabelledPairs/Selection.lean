/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Poset
public import TopologyByExample.Forcing.LabelledPairs.Readable
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Selecting pairs which avoid earlier separators

At a limit of cofinality `ω₁`, suppose arbitrarily late stages admit pairs with fresh
labels which avoid every separator in that stage. Choose one such pair at each countable
ordinal, with its stage late enough to contain the preceding choices. The stages can be
required eventually to exceed every given bound. In particular each countable name for
a tuple family belongs to all sufficiently late stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC MillerReflect

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α X e : ZFSet.{u}}

/-- Beyond each bound, one can avoid all the separators of some stage and also avoid
a prescribed countable set of labels. -/
@[expose] def Fresh {hα : B.Index α} (hG : IsGeneric (B.poset hα) G) (X : ZFSet.{u}) : Prop :=
  ∀ β ∈ α, ∀ A ∈ (M.extend _ hG).carrier, IsCountableIn (M.extend _ hG).carrier A →
    ∃ γ, ∃ hγ : γ ∈ α, β ∈ γ ∧ ∃ x ∈ X, (∀ y ∈ A, Different x y) ∧
      ∀ w ∈ powersetIn (earlier hG hγ).carrier ZFSet.omega, ¬ Separates w x

private theorem different_ne {x y : ZFSet.{u}} (h : Different x y) : x ≠ y := by
  obtain ⟨n, -, hn⟩ := h
  exact fun he ↦ hn (he ▸ Iff.rfl)

private theorem different_symm {x y : ZFSet.{u}} (h : Different x y) : Different y x :=
  let ⟨n, hn, h⟩ := h
  ⟨n, hn, fun h' ↦ h h'.symm⟩

/-- A sequence with distinct labels and witnesses to avoidance at successively later stages. -/
private theorem exists_selection {hα : α ∈ aleph2In M.carrier}
    (hG : IsGeneric (B.poset (B.index_lt hα)) G) (hb : CountablyBounded M.carrier α)
    (he : e ∈ M.carrier) (hef : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier) α e)
    (hX : X ∈ (M.extend _ hG).carrier) (hXs : X ⊆ omegaFunsIn (M.extend _ hG).carrier)
    (hf : Fresh hG X) :
    ∃ y ∈ (M.extend _ hG).carrier, ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier) X y ∧
      ∀ i ∈ aleph1In (M.extend _ hG).carrier,
        (∀ j ∈ i, Different (apply y i) (apply y j)) ∧
        ∃ γ, ∃ hγ : γ ∈ α, (∀ j ∈ i, apply e j ∈ γ) ∧
          (∀ j ∈ i, apply y j ∈ (earlier hG hγ).carrier) ∧
          ∀ w ∈ powersetIn (earlier hG hγ).carrier ZFSet.omega, ¬ Separates w (apply y i) := by
  let K := (M.extend _ hG).carrier
  have hK : TransitiveModel K := (M.extend _ hG).model
  have hs : M.carrier ⊆ K := subset_genericExtension _ hG.one_mem
  have hO := aleph1In_mem (M := K)
  have hαM := trans aleph2In_mem hα
  have hαK := hs hαM
  have hαo := isOrdinal_aleph2In.mem hα
  have hbK : CountablyBounded K α := hb.extend _
    (isProperIn_of_hasCCC _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα))) hG hαM
  have heK := hs he
  let D := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  have hD : D ∈ M.carrier := prod_mem omega_mem omega_mem
  have hDK := hs hD
  let g := genericSet (B.poset (B.index_lt hα)) G
  have hg : g ∈ K := genericSet_mem_genericExtension _ hG.toIsFilter
  let U := ocaNames M.carrier D
  let W := ocaNames M.carrier ZFSet.omega
  have hU : U ∈ K := hs (ocaNames_mem hD)
  have hW : W ∈ K := hs (ocaNames_mem omega_mem)
  have hE : Definable2 K fun x γ ↦ Early D U g γ x := by unfold Early; zfdef
  have hR : Definable2 K (Early ZFSet.omega W g) := by unfold Early; zfdef
  have hd : Definable2 K Different := by unfold Different Bit; zfdef
  have hsep : Definable2 K Separates := by unfold Separates Left Right; zfdef
  let Step (i r x : ZFSet.{u}) := (∀ y ∈ ran r, Different x y) ∧
    ∃ γ ∈ α, (∀ j ∈ i, apply e j ∈ γ) ∧ (∀ y ∈ ran r, Early D U g γ y) ∧
      ∀ w ∈ K, Early ZFSet.omega W g γ w → ¬ Separates w x
  have hstep : Definable3 K Step := by unfold Step; zfdef [hd, hE, hR, hsep]
  obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
  obtain ⟨_, _, _, x₀, hx₀, -⟩ := hf β hβ ∅ (empty_mem _) isCountableIn_empty
  obtain ⟨y, hy, hyS⟩ := exists_ord_seq_of_step hO isOrdinal_aleph1In hX hx₀ hstep
    fun i hi r hr hrf _ ↦ by
      have hiK := trans hO hi
      have hic := isCountableIn_of_mem_aleph1In hi
      have hrc := isCountableIn_ran hiK hic hr hrf
      obtain ⟨δ, hδ, hδe⟩ := hbK.bound hαK hiK hic
        (P := fun j z ↦ apply e j = z) (by zfdef) fun j hj ↦
          ⟨_, apply_mem_codomain hef (isOrdinal_aleph1In.isTransitive _ hi hj), rfl⟩
      obtain ⟨ε, hε, hεr⟩ := hbK.bound hαK (ran_mem hr) hrc hE fun z hz ↦ by
        have hzX := ran_subset_of_isFunc hrf hz
        have hzs := (mem_omegaFunsIn.mp (hXs hzX)).2.1
        obtain ⟨ξ, hξ, h⟩ := exists_earlier (hα := hα) hG hb hD (trans hX hzX) hzs
          (isCountableIn_of_subset (trans hX hzX) hDK hzs hasInjectionIn_omega_prod_omega)
        exact ⟨ξ, hξ, (early_iff hG hξ hD).mpr ⟨h, hzs⟩⟩
      obtain ⟨γ, hγ, hu, x, hx, hxd, hxa⟩ :=
        hf _ (union_mem_of_isOrdinal hαo hδ hε) _ (ran_mem hr) hrc
      have hsub := (hαo.mem hγ).isTransitive _ hu
      refine ⟨x, hx, hxd, γ, hγ, fun j hj ↦ ?_, fun z hz ↦ ?_, fun w _ hw ↦ ?_⟩
      · obtain ⟨_, hjδ, rfl⟩ := hδe j hj
        exact hsub (ZFSet.mem_union.mpr (.inl hjδ))
      · obtain ⟨ξ, hξε, hzξ⟩ := hεr z hz
        have hξγ := hsub (ZFSet.mem_union.mpr (.inr hξε))
        have hξ := hαo.isTransitive _ hγ hξγ
        obtain ⟨hzM, hzs⟩ := (early_iff hG hξ hD).mp hzξ
        exact (early_iff hG hγ hD).mpr ⟨earlier_mono hG hξ hγ
          ((hαo.mem hγ).isTransitive _ hξγ) hzM, hzs⟩
      · exact hxa w ((mem_powersetIn omega_mem).mpr ((early_iff hG hγ omega_mem).mp hw))
  obtain ⟨hy, hyf⟩ := (mem_funsIn hO hX).mp hy
  refine ⟨y, hy, hyf, fun i hi ↦ ?_⟩
  have hyj {j} (hj : j ∈ i) : apply y j ∈ ran (restrict y i) :=
    mem_ran.mpr ⟨j, pair_mem_restrict.mpr
      ⟨pair_apply_mem_of_isFunc hyf (isOrdinal_aleph1In.isTransitive _ hi hj), hj⟩⟩
  obtain ⟨h1, γ, hγ, h2, h3, h4⟩ := hyS i hi
  refine ⟨fun _ hj ↦ h1 _ (hyj hj), γ, hγ, h2,
    fun _ hj ↦ ((early_iff hG hγ hD).mp (h3 _ (hyj hj))).1, fun w hw ↦ ?_⟩
  have hm := (mem_powersetIn omega_mem).mp hw
  exact h4 w (earlier_sub hG hγ hm.1) ((early_iff hG hγ omega_mem).mpr hm)

/-- Select one pair of each chosen label and a corresponding sequence of earlier models. -/
theorem Fresh.exists_stages {hα : α ∈ aleph2In M.carrier}
    {hG : IsGeneric (B.poset (B.index_lt hα)) G} (hf : Fresh hG X)
    (hb : CountablyBounded M.carrier α) (he : e ∈ M.carrier)
    (hef : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier) α e)
    (hes : ∀ β ∈ α, ∃ i ∈ aleph1In (M.extend _ hG).carrier, apply e i = β)
    (hX : X ∈ (M.extend _ hG).carrier) (hXs : X ⊆ omegaFunsIn (M.extend _ hG).carrier)
    (T : ForcingPoset M.carrier) :
    ∃ y ∈ (M.extend _ hG).carrier, ran y ⊆ X ∧
      IsInjection (aleph1In (M.extend _ hG).carrier) (ran y) y ∧
      (∀ x ∈ ran y, ∀ z ∈ ran y, x ≠ z → Different x z) ∧
      Nonempty (Stages (M.extend _ hG) (T.lift (subset_genericExtension _ hG.one_mem))
        (ran y) y) := by
  classical
  let K := M.extend _ hG
  have ho := isOrdinal_aleph2In.mem hα
  obtain ⟨y, hy, hyf, hsel⟩ := exists_selection (hα := hα) hG hb he hef hX hXs hf
  have hi := isFunction_of_isFunc hyf
  have hf' := hi.isFunc_dom_ran
  rw [dom_eq_of_isFunc hyf] at hf'
  have hd {i j} (hi : i ∈ aleph1In K.carrier) (hj : j ∈ aleph1In K.carrier) (hne : i ≠ j) :
      Different (apply y i) (apply y j) := by
    rcases (isOrdinal_aleph1In.mem hi).mem_trichotomous (isOrdinal_aleph1In.mem hj) with
      h | h | h
    exacts [different_symm ((hsel _ hj).1 _ h), (hne h).elim, (hsel _ hi).1 _ h]
  have hex (i : ZFSet.{u}) : ∃ N : CTM.{u}, i ∈ aleph1In K.carrier →
      M.carrier ⊆ N.carrier ∧ N.carrier ⊆ K.carrier ∧
      (∀ j ∈ i, apply y j ∈ N.carrier) ∧
      (∀ w ∈ powersetIn N.carrier ZFSet.omega, ¬ Separates w (apply y i)) ∧
      ∀ j ∈ i, ∀ hj : apply e j ∈ α, (earlier hG hj).carrier ⊆ N.carrier := by
    by_cases hi : i ∈ aleph1In K.carrier
    · obtain ⟨γ, hγ, hγe, hp, ha⟩ := (hsel i hi).2
      exact ⟨earlier hG hγ, fun _ ↦ ⟨earlier_ground hG hγ, earlier_sub hG hγ, hp, ha,
        fun j hj he ↦ earlier_mono hG he hγ ((ho.mem hγ).isTransitive _ (hγe j hj))⟩⟩
    · exact ⟨K, fun h ↦ (hi h).elim⟩
  choose N hN using hex
  have hs := ran_subset_of_isFunc hyf
  refine ⟨y, hy, hs, isInjection_of_apply_inj hf' (fun i hi j hj he ↦ by
    by_contra hne
    exact different_ne (hd hi hj hne) he), fun x hx z hz hne ↦ ?_,
    ⟨⟨N, fun i hi ↦ (hN i hi).2.1, fun i hi ↦ ⟨(hN i hi).1 T.P_mem, (hN i hi).1 T.le_mem⟩,
      fun i hi ↦ (hN i hi).2.2.1, fun i hi ↦ (hN i hi).2.2.2.1, fun R hR ↦ ?_⟩⟩⟩
  · obtain ⟨i, hip⟩ := mem_ran.mp hx
    obtain ⟨j, hjp⟩ := mem_ran.mp hz
    obtain rfl := apply_eq_of_mem hi hip
    obtain rfl := apply_eq_of_mem hi hjp
    exact hd (ZFSet.pair_mem_prod.mp (hyf.1 hip)).1 (ZFSet.pair_mem_prod.mp (hyf.1 hjp)).1
      (fun h ↦ hne (h ▸ rfl))
  · obtain ⟨β, hβ, hRβ⟩ := exists_earlier_relation (hα := hα) hG hb T.P_mem
      (ran_mem hy) (hs.trans hXs) hR
    obtain ⟨j, hj, rfl⟩ := hes β hβ
    exact ⟨j, hj, fun i hi hji ↦ (hN i hi).2.2.2.2 j hji hβ hRβ⟩

end TopologyByExample.Forcing.LabelledPairs
