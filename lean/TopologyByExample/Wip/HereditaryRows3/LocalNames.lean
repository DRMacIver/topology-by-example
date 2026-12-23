/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HereditaryRows3.LocaleTwins
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.DiamondModels.Colouring
import TopologyByExample.Forcing.Layer030
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Countable.Family

/-!
# Names which depend on part of the generic filter

Let `B` be an iteration of normal copies. Each set of the extension with countably many possible
elements has a name whose value depends only on a countable part of the generic filter, and each set
of the extension at an earlier stage has a name whose value depends only on the generic filter of
that stage. If a condition of a generic filter forces a statement, then there are two generic
filters which contain it, give the same values to all names of this kind, and have opposite first
values at any given stages of Hechler forcing outside a finite set.

* `Book.exists_countable_name`, `Book.exists_stage_name`, `Book.exists_firstZero_name`: names.
* `NormalBook.exists_twins_of_mem`: two generic filters which contain a given condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

namespace Book

/-- A condition is a countable set. -/
private theorem isCountableIn_condition {α t : ZFSet.{u}} (hα : B.Index α)
    (ht : t ∈ fsDomain M.carrier α) : IsCountableIn M.carrier t := by
  obtain ⟨htM, hts, hti, htf⟩ := (mem_fsDomain (B.index_mem hα)).mp ht
  have hf : {x | x ∈ t}.Finite := by
    refine ((CohenSymmetry.finite_out htf).image fun x ↦ ZFSet.pair x (apply t x)).subset
      fun z hz ↦ ?_
    obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (hts hz)
    exact ⟨a, mem_dom.mpr ⟨b, hz⟩, congrArg (ZFSet.pair a) (apply_eq_of_mem hti hz)⟩
  obtain ⟨b, hb, hbf, hbm⟩ := CohenSymmetry.realise_finite (M := M.carrier) hf fun x hx ↦
    TransitiveModel.trans htM hx
  obtain rfl : b = t := ZFSet.ext hbm
  exact isCountableIn_of_isFiniteIn hb hbf

/-- A set of the extension with countably many possible elements has a name whose value depends only
on countably many stages and values. -/
theorem exists_countable_name (hG : IsGeneric (B.poset B.index_top) G) {D x : ZFSet.{u}}
    (hD : D ∈ M.carrier) (hDc : IsCountableIn M.carrier D) (hx : x ∈ (M.extend _ hG).carrier)
    (hxD : x ⊆ D) : ∃ ν ∈ M.carrier, IsName (B.poset B.index_top).P ν ∧ val G ν = x ∧
      ∃ s₀ ∈ cntSubsetsIn M.carrier (aleph2In M.carrier), ∀ G₁ G₂,
        IsGeneric (B.poset B.index_top) G₁ → IsGeneric (B.poset B.index_top) G₂ →
          (∀ t ∈ fsDomain M.carrier (aleph2In M.carrier), (∀ ε i, ZFSet.pair ε i ∈ t →
            ε ∈ s₀ ∧ i ∈ s₀) → (t ∈ G₁ ↔ t ∈ G₂)) → val G₁ ν = val G₂ ν := by
  have h2 := aleph2In_mem (M := M.carrier)
  have hccc : HasCCC M.carrier (B.poset B.index_top) :=
    fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨σ, hσ, hσn, rfl⟩ := hx
  obtain ⟨F, hF, -, hFe⟩ := ccc_nice_antichain_map M (B.poset B.index_top) hD hσ hσn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hD (antichainsIn_mem _)).mp hF
  have hFi := isFunction_of_isFunc hFf
  have ha {d : ZFSet.{u}} (hd : d ∈ D) := pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hd)
  obtain ⟨X, hX⟩ : ∃ X, X = ran F := ⟨_, rfl⟩
  have hXM : X ∈ M.carrier := hX ▸ ran_mem hFM
  obtain ⟨ν, hν, hνn, hνe⟩ := DiamondModels.exists_name_of_relation (Q := B.poset B.index_top) hD
    (show Definable2 M.carrier fun z p ↦ ∃ A ∈ X, ZFSet.pair z A ∈ F ∧ p ∈ A by zfdef)
  have hval (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset B.index_top) K) (z : ZFSet.{u}) :
      z ∈ val K ν ↔ z ∈ D ∧ ∃ p ∈ apply F z, p ∈ K := by
    rw [hνe K hK]
    refine and_congr_right fun hz ↦ ⟨?_, fun ⟨p, hp, hpK⟩ ↦
      ⟨p, hpK, _, hX ▸ mem_ran.mpr ⟨z, ha hz⟩, ha hz, hp⟩⟩
    rintro ⟨p, hp, A, -, hA, hpA⟩
    exact ⟨p, hFi.2 _ _ _ hA (ha hz) ▸ hpA, hp⟩
  -- the pairs of a stage and a value which occur in the name
  let W := ZFSet.sUnion (ZFSet.sUnion (ran F))
  have hanti (s : ZFSet.{u}) (hs : s ∈ ran F) :=
    (mem_antichainsIn (B.poset B.index_top)).mp ((mem_ran.mp hs).elim fun _ h ↦
      (ZFSet.pair_mem_prod.mp (hFf.1 h)).2)
  have hWM : W ∈ M.carrier := sUnion_mem (sUnion_mem (ran_mem hFM))
  have hP {p : ZFSet.{u}} (hp : p ∈ ZFSet.sUnion (ran F)) :
      p ∈ fsDomain M.carrier (aleph2In M.carrier) := by
    obtain ⟨s, hs, hps⟩ := ZFSet.mem_sUnion.mp hp
    exact (hanti s hs).2.1 hps
  have hWs : W ⊆ ZFSet.prod (aleph2In M.carrier) (aleph1In M.carrier) := fun z hz ↦ by
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_fsDomain h2).mp (hP hp)).2.1 hzp
  have hWc : IsCountableIn M.carrier W := by
    refine isCountableIn_sUnion_of_isCountableIn (sUnion_mem (ran_mem hFM))
      (isCountableIn_sUnion_of_isCountableIn (ran_mem hFM)
        (isCountableIn_of_hasInjectionIn (ran_mem hFM) hD
          (hasInjectionIn_ran_of_func hD hFM hFf) hDc) fun s hs ↦
            hccc s (hanti s hs).1 (hanti s hs).2) fun p hp ↦
              isCountableIn_condition B.index_top (hP hp)
  obtain ⟨hc1, hc2⟩ := Singular.isCountableIn_fields hWM hWs hWc
  refine ⟨ν, hν, hνn, ?_, dom W ∪ ran W, (mem_cntSubsetsIn h2).mpr
    ⟨union_mem (dom_mem hWM) (ran_mem hWM), fun x hx ↦ ?_,
      isCountableIn_union (dom_mem hWM) (ran_mem hWM) hc1 hc2⟩, fun G₁ G₂ h1 h2 h ↦ ?_⟩
  · ext z
    rw [hval G hG]
    exact ⟨fun ⟨hz, h⟩ ↦ (hFe z hz G hG).mpr h, fun hz ↦ ⟨hxD hz, (hFe z (hxD hz) G hG).mp hz⟩⟩
  · rcases ZFSet.mem_union.mp hx with hx | hx
    · obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact (ZFSet.pair_mem_prod.mp (hWs hy)).1
    · obtain ⟨y, hy⟩ := mem_ran.mp hx
      exact isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
        (ZFSet.pair_mem_prod.mp (hWs hy)).2
  · ext z
    rw [hval G₁ h1, hval G₂ h2]
    refine and_congr_right fun hz ↦ exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
    have hpu := ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨z, ha hz⟩, hp⟩
    refine h p (hP hpu) fun ε i hi ↦ ?_
    have hiW := ZFSet.mem_sUnion.mpr ⟨p, hpu, hi⟩
    exact ⟨ZFSet.mem_union.mpr (.inl (mem_dom.mpr ⟨i, hiW⟩)),
      ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨ε, hiW⟩))⟩

/-- A set of the extension at an earlier stage has a name whose value depends only on the generic
filter of this stage. -/
theorem exists_stage_name (hG : IsGeneric (B.poset B.index_top) G) {D x γ : ZFSet.{u}}
    (hD : D ∈ M.carrier) (hγ : B.Index γ) (hK : IsGeneric (B.poset hγ) (B.res G γ))
    (hx : x ∈ (M.extend _ hK).carrier) (hxD : x ⊆ D) :
    ∃ ν ∈ M.carrier, IsName (B.poset B.index_top).P ν ∧ val G ν = x ∧ ∀ G₁ G₂,
      IsGeneric (B.poset B.index_top) G₁ → IsGeneric (B.poset B.index_top) G₂ →
        B.res G₁ γ = B.res G₂ γ → val G₁ ν = val G₂ ν := by
  have hccc : HasCCC M.carrier (B.poset hγ) := fsIter_hasCCC M B.mem B.func _ hγ
  obtain ⟨σ, hσ, hσn, rfl⟩ := hx
  obtain ⟨F, hF, -, hFe⟩ := ccc_nice_antichain_map M (B.poset hγ) hD hσ hσn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hD (antichainsIn_mem _)).mp hF
  have hFi := isFunction_of_isFunc hFf
  have ha {d : ZFSet.{u}} (hd : d ∈ D) := pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hd)
  obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M.carrier γ := ⟨_, rfl⟩
  have hPM : P ∈ M.carrier := hP ▸ fsDomain_mem (B.index_mem hγ)
  obtain ⟨X, hX⟩ : ∃ X, X = ran F := ⟨_, rfl⟩
  have hXM : X ∈ M.carrier := hX ▸ ran_mem hFM
  obtain ⟨ν, hν, hνn, hνe⟩ := DiamondModels.exists_name_of_relation (Q := B.poset B.index_top) hD
    (show Definable2 M.carrier fun z p ↦ p ∈ P ∧ ∃ A ∈ X, ZFSet.pair z A ∈ F ∧ p ∈ A by zfdef)
  have hval (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset B.index_top) K) (z : ZFSet.{u}) :
      z ∈ val K ν ↔ z ∈ D ∧ ∃ p ∈ apply F z, p ∈ B.res K γ := by
    rw [hνe K hK]
    refine and_congr_right fun hz ↦ ⟨?_, fun ⟨p, hp, hpK⟩ ↦
      ⟨p, hpK.1, hP ▸ hpK.2, _, hX ▸ mem_ran.mpr ⟨z, ha hz⟩, ha hz, hp⟩⟩
    rintro ⟨p, hp, hpP, A, -, hA, hpA⟩
    exact ⟨p, hFi.2 _ _ _ hA (ha hz) ▸ hpA, hp, hP ▸ hpP⟩
  refine ⟨ν, hν, hνn, ?_, fun G₁ G₂ h1 h2 h ↦ ?_⟩
  · ext z
    rw [hval G hG]
    exact ⟨fun ⟨hz, h⟩ ↦ (hFe z hz _ hK).mpr h, fun hz ↦ ⟨hxD hz, (hFe z (hxD hz) _ hK).mp hz⟩⟩
  · ext z
    rw [hval G₁ h1, hval G₂ h2, h]

/-- There is a name for the set of all indices such that the real given by the generic filter at
the corresponding stage has first value `0`. -/
theorem exists_firstZero_name (B : Book M) {I L h : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hL : L ∈ M.carrier) (hh : h ∈ M.carrier) (hf : ZFSet.IsFunc I (aleph2In M.carrier) h) :
    ∃ ν ∈ M.carrier, IsName (B.poset B.index_top).P ν ∧
      ∀ K, IsGeneric (B.poset B.index_top) K → ∀ i, i ∈ val K ν ↔ i ∈ I ∧
        FirstZero (aleph1In M.carrier) L (B.coord K (apply h i)) := by
  obtain ⟨O, hO⟩ : ∃ O, O = aleph1In M.carrier := ⟨_, rfl⟩
  have hOM : O ∈ M.carrier := hO ▸ aleph1In_mem
  obtain ⟨F, hF⟩ : ∃ F, F = Hechler.FS.{u} := ⟨_, rfl⟩
  have hFM : F ∈ M.carrier := hF ▸ Hechler.FS_mem
  obtain ⟨c, hc⟩ : ∃ c, c = snoc (∅ : ZFSet.{u}) ∅ := ⟨_, rfl⟩
  have hcF : snoc (∅ : ZFSet.{u}) ∅ ∈ Hechler.FS.{u} :=
    snoc_mem_finSeqs empty_mem_finSeqs_omega ZFSet.omega_zero
  have hcM : c ∈ M.carrier := hc ▸ TransitiveModel.trans Hechler.FS_mem hcF
  obtain ⟨X, hX⟩ : ∃ X, X = ran h := ⟨_, rfl⟩
  have hXM : X ∈ M.carrier := hX ▸ ran_mem hh
  obtain ⟨ν, hν, hνn, hνe⟩ := DiamondModels.exists_name_of_relation (Q := B.poset B.index_top) hI
    (show Definable2 M.carrier fun z p ↦ ∃ β ∈ X, ZFSet.pair z β ∈ h ∧ ∃ ζ ∈ O,
      ZFSet.pair β ζ ∈ p ∧ ∃ s ∈ F, ∃ i ∈ O, ZFSet.pair ζ (ZFSet.pair s i) ∈ L ∧ c ⊆ s by zfdef)
  refine ⟨ν, hν, hνn, fun K hK z ↦ ?_⟩
  rw [hνe K hK]
  refine and_congr_right fun hz ↦ ?_
  have hi := isFunction_of_isFunc hf
  have hb := pair_apply_mem hi ((dom_eq_of_isFunc hf).symm ▸ hz)
  subst hO hF hc hX
  constructor
  · rintro ⟨p, hp, β, -, hβ, ζ, hζ, hpζ, h⟩
    obtain rfl := hi.2 _ _ _ hβ hb
    exact ⟨ζ, mem_coord.mpr ⟨hζ, p, hp, hpζ⟩, h⟩
  · rintro ⟨ζ, hζ, h⟩
    obtain ⟨hζ, p, hp, hpζ⟩ := mem_coord.mp hζ
    exact ⟨p, hp, _, mem_ran.mpr ⟨z, hb⟩, hb, ζ, hζ, hpζ, h⟩

end Book

/-- **Twins with a given condition.** Let `q` belong to a generic filter `G`. There are generic
filters `G₁` and `G₂` which contain `q`, agree with `G` before `γ`, agree at the stages in `E`
below `δ`, and have opposite first values at all stages of `C` from `γ` on, up to finitely many. -/
theorem NormalBook.exists_twins_of_mem {J L Q E δ γ q : ZFSet.{u}} (h : NormalBook M B J L Q)
    (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α) (hE : Locale M B J L E δ)
    (hG : IsGeneric (B.poset B.index_top) G) (hq : q ∈ G) (hγ : B.Index γ) {C : Set ZFSet.{u}}
    (hC : HechlerStages B L C) (hCE : ∀ β ∈ C, β ∉ E) :
    ∃ G₁ G₂, IsGeneric (B.poset B.index_top) G₁ ∧ IsGeneric (B.poset B.index_top) G₂ ∧
      q ∈ G₁ ∧ q ∈ G₂ ∧ B.res G₁ γ = B.res G₂ γ ∧
      (∀ t ∈ fsDomain M.carrier (aleph2In M.carrier),
        (∀ ε i, ZFSet.pair ε i ∈ t → ε ∈ E ∧ i ∈ δ) → (t ∈ G₁ ↔ t ∈ G₂)) ∧
      ∃ T : Set ZFSet.{u}, T.Finite ∧ ∀ β ∈ C, β ∉ T → β ∈ aleph2In M.carrier → γ ⊆ β →
        (FirstZero (aleph1In M.carrier) L (B.coord G₁ β) ↔
          ¬FirstZero (aleph1In M.carrier) L (B.coord G₂ β)) := by
  obtain ⟨r, hr, hd, hrq⟩ := h.exists_decided _ B.index_top G hG q hq
  have hs := B.index_subset hγ
  obtain ⟨G₁, G₂, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h.exists_twins (C := C \ {β | β ∈ dom r})
    hgood hE (fun β hβ ↦ hC β hβ.1) (fun β hβ ↦ hCE β hβ.1) hγ
    (Book.res_generic B.index_top hγ hs hG) (hG.subset hr)
    (Book.restrict_mem_res B.index_top hγ hs hG hr) (fun β hβ _ ↦ hβ.2) hd
  exact ⟨G₁, G₂, h1, h2, hrq _ h1 h5, hrq _ h2 h6, h3.trans h4.symm, h7, {β | β ∈ dom r},
    CohenSymmetry.finite_out ((mem_fsDomain aleph2In_mem).mp (hG.subset hr)).2.2.2,
    fun β hβ hβT ↦ h8 β ⟨hβ, hβT⟩⟩

end TopologyByExample.Forcing
