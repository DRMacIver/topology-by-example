/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CanjarQSet.Coding
import TopologyByExample.Forcing.RandomTreeIteration.Book
import TopologyByExample.Forcing.CanjarIteration.Book
import TopologyByExample.Forcing.RandomTreeIteration.Labels
import TopologyByExample.Forcing.RandomTreeIteration.Model
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# An iteration that keeps a family unbounded with labels

The iteration uses posets with linked colourings, posets without new reals, and the posets obtained
from ultrafilters. An increasing family that is unbounded with labels stays so. For the first two
classes and at limits this is known in an equivalent form. For the last class it follows from the
corresponding property of a single stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

variable {M : CTM.{u}} {B : Book M} {β A Z F : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A successor stage whose preorder keeps the family unbounded with labels. -/
theorem unbounded_succ (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier) (hA : A ∈ M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (h : Keep (M.extend _ hK).carrier (aleph1In M.carrier) A Z F (B.rel hβ (B.res G β))) :
    LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A Z F := by
  intro D hD
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨R, hRe⟩ : ∃ R, R = B.rel hβ (B.res G β) := ⟨_, rfl⟩
  have hR : R ∈ (M.extend _ hK).carrier := hRe ▸
    fsEvalRel_mem_ext hMN (Book.name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ :=
    (fsIter_isPreorder_iff M B.mem B.func hil (Book.name_mem hβ)).mp hgood.1 _ hK
  change ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ B.rel hβ (B.res G β) at hrefl
  change ∀ ξ η ζ, ZFSet.pair ξ η ∈ B.rel hβ (B.res G β) → ZFSet.pair η ζ ∈
    B.rel hβ (B.res G β) → ZFSet.pair ξ ζ ∈ B.rel hβ (B.res G β) at htr
  obtain ⟨T, hT, hTd, hTD⟩ := Book.exists_succ_table hβ hgood hG hK
    (prod_mem hω (prod_mem hω hF)) hD
  have hcommon {p q : ZFSet.{u}} (hp : p ∈ G) (hpd : β ∈ dom p) (hq : q ∈ G) (hqd : β ∈ dom q) :
      ∃ v ∈ G, β ∈ dom v ∧ apply v β ∈ aleph1In M.carrier ∧
        ZFSet.pair (apply v β) (apply p β) ∈ B.rel hβ (B.res G β) ∧
        ZFSet.pair (apply v β) (apply q β) ∈ B.rel hβ (B.res G β) := by
    obtain ⟨u, hu, hup, huq⟩ := hG.directed hp hq
    obtain ⟨v, hv, hvd, hvu⟩ := Book.exists_top hβ hG hu
    have hvK := Book.restrict_mem_res hi hil hsub hG hv
    exact ⟨v, hv, hvd, (Book.dom_apply hi (hG.subset hv) hvd).1,
      Book.rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu hup) hpd hvK,
      Book.rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu huq) hqd hvK⟩
  rw [← hRe] at h hrefl htr hTd hcommon
  have hWN := hMN hW
  have hZN := hMN hZ
  have hFN := hMN hF
  have hAN := hMN hA
  obtain ⟨ρ, hρ, h⟩ := h T hT
  have hρN := TransitiveModel.trans hWN hρ
  refine ⟨ρ, hρ, fun y hy htot m hm ↦ ?_⟩
  have hyN := TransitiveModel.trans hZN hy
  have hmN : m ∈ (M.extend _ hK).carrier := TransitiveModel.trans omega_mem hm
  -- some condition in the filter forces the relation to be total
  obtain ⟨p, hpG, hpd, hpD⟩ := Book.exists_top_mem hβ hG hK (D := ZFSet.sep (fun ξ ↦
      (∀ η ∈ aleph1In M.carrier, ZFSet.pair η ξ ∈ R → ∀ n ∈ ZFSet.omega.{u},
        ∃ θ ∈ aleph1In M.carrier, ZFSet.pair θ η ∈ R ∧ ∃ v ∈ ZFSet.omega.{u}, ∃ U ∈ F,
          (∀ k ∈ U, k ∉ y) ∧ ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v U)) ∈ T) ∨
      ∃ n ∈ ZFSet.omega.{u}, ∀ θ ∈ aleph1In M.carrier, ZFSet.pair θ ξ ∈ R →
        ¬ ∃ v ∈ ZFSet.omega.{u}, ∃ U ∈ F, (∀ k ∈ U, k ∉ y) ∧
          ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v U)) ∈ T) (aleph1In M.carrier))
      (sep_mem' hWN (by definable_terms)) fun ζ hζ ↦ by
    rw [← hRe]
    by_cases hc : ∀ η ∈ aleph1In M.carrier, ZFSet.pair η ζ ∈ R → ∀ n ∈ ZFSet.omega.{u},
        ∃ θ ∈ aleph1In M.carrier, ZFSet.pair θ η ∈ R ∧ ∃ v ∈ ZFSet.omega.{u}, ∃ U ∈ F,
          (∀ k ∈ U, k ∉ y) ∧ ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v U)) ∈ T
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inl hc⟩, hζ, hrefl ζ hζ⟩
    · push Not at hc
      obtain ⟨η, hη, hle, n, hn, hc⟩ := hc
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, .inr ⟨n, hn, fun θ hθ hθη ⟨v, hv, U, hU, hUy, hD⟩ ↦
        hc θ hθ hθη v hv U hU hUy hD⟩⟩, hη, hle⟩
  obtain ⟨hpW, hp | ⟨n, hn, hp⟩⟩ := ZFSet.mem_sep.mp hpD
  swap
  · obtain ⟨v, hv, U, hU, hUy, hvD⟩ := htot n hn
    obtain ⟨q, hq, hqd, hqT⟩ := (hTD _ (ZFSet.pair_mem_prod.mpr
      ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hU⟩⟩)).mp hvD
    obtain ⟨r, -, -, hrW, hrq, hrp⟩ := hcommon hq hqd hpG hpd
    exact (hp _ hrW hrp ⟨v, hv, U, hU, hUy, hTd _ _ _ hrq hqT⟩).elim
  have hpN := TransitiveModel.trans hWN hpW
  replace h := h y hy _ hpW hp
  obtain ⟨q, hqG, hqd, hqD⟩ := Book.exists_top_mem hβ hG hK (D := ZFSet.sep (fun θ ↦
      (∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u}, (∃ U ∈ F, (∀ k ∈ U, k ∉ y) ∧
        ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v U)) ∈ T) ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ A) ∨
      ¬ ∃ σ ∈ aleph1In M.carrier, ZFSet.pair σ θ ∈ R ∧ ZFSet.pair σ (apply p β) ∈ R)
        (aleph1In M.carrier)) (sep_mem' hWN (by definable_terms)) fun ζ hζ ↦ by
    rw [← hRe]
    by_cases hcomp : ∃ σ ∈ aleph1In M.carrier, ZFSet.pair σ ζ ∈ R ∧ ZFSet.pair σ (apply p β) ∈ R
    · obtain ⟨σ, hσ, hσζ, hσp⟩ := hcomp
      obtain ⟨n, hn, hmn, θ, hθ, v, hv, ⟨U, hU, hUy, hD⟩, hB, τ, hτ, hτθ, hτσ⟩ :=
        h σ hσ hσp m hm
      exact ⟨τ, ZFSet.mem_sep.mpr ⟨hτ, .inl ⟨n, hn, hmn, v, hv, ⟨U, hU, hUy,
        hTd _ _ _ hτθ hD⟩, hB⟩⟩, hτ, htr _ _ _ hτσ hσζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hqD).2 with ⟨n, hn, hmn, v, hv, ⟨U, hU, hUy, hD⟩, hB⟩ | h2
  · exact ⟨n, hn, hmn, v, hv, ⟨U, hU, hUy, (hTD _ (ZFSet.pair_mem_prod.mpr
      ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hU⟩⟩)).mpr ⟨q, hqG, hqd, hD⟩⟩, hB⟩
  · obtain ⟨v, -, -, hvW, hvq, hvp⟩ := hcommon hqG hqd hpG hpd
    exact (h2 ⟨_, hvW, hvq, hvp⟩).elim

/-- An iteration of posets with linked colourings, posets without new reals and posets that keep the
family unbounded with labels keeps the family unbounded with labels. -/
theorem unbounded_extend {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (h0 : ∅ ∈ d.F) (hFc : IsCountableIn M.carrier
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F))
    (hA : A ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) A)
    (hB : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        (∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
          Linked d (B.rel hβ K) c e) ∨
        Settles (M.extend _ hK).carrier (aleph1In M.carrier)
          (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) (B.rel hβ K) ∨
        (LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
          Keep (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F (B.rel hβ K)))
    (h : LabelledUnbounded M.carrier (aleph1In M.carrier) A d.Z d.F) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW1 := aleph1In_mem (M := M.carrier)
  have hI := prod_mem hω hω
  have hIF := prod_mem hI hd.F
  -- the two forms of the property are equivalent
  have hto {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G)
      (h : LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F)
      {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : CatchesLabelled (aleph1In M.carrier) d.Z d.F A
        (starts M.carrier k) (M.extend _ hG).carrier := by
    have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    exact h.catches hinc (hMG hW1) (hMG hd.Z) (hMG hd.F) h0 (hMG hA) hk
  have hfrom {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G)
      (h : ∀ k ∈ ZFSet.omega.{u}, CatchesLabelled (aleph1In M.carrier) d.Z d.F A
        (starts M.carrier k) (M.extend _ hG).carrier) :
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F := by
    have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG
    rw [← h1] at h ⊢
    exact .of_catches (hMG hd.Z) (hMG hd.F) (hMG hA) h
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hEI {k : ZFSet.{u}} : ∀ e ∈ starts M.carrier k, e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega :=
    fun e he ↦ subset_of_mem_starts he
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier,
        C ⊆ ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F → C ∈ (M.extend _ hK).carrier) :
      LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) A d.Z d.F := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact hfrom hα hG fun k hk ↦ (hto _ hK (ih β hβ _ _ hK) hk).of_no_new
      (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ) (B.subset_of_mem hα hβ) hK hG
        rfl) (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hA) (hMK (starts_mem hk)) hEI hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact hfrom hα hG fun k hk ↦ (h.catches hinc hW1 hd.Z hd.F h0 hA hk).of_no_new hMG hW1 hd.Z hd.F
      hI hA (starts_mem hk) hEI fun C hC hCI ↦ Book.no_new_zero hG hIF hC hCI
  · have hK := Book.res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
        ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
      have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
        fsEvalRel_mem_ext hMK (Book.name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
      obtain ⟨hrefl, -, htr⟩ :=
        (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ)).mp hgood.1 _ hK
      have hβc := ih β hm (B.index_lt hβ) _ hK
      rcases hB β hβ _ hK with ⟨c, hc, e, he, hL⟩ | hS | hS
      · refine hfrom hα hG fun k hk ↦ Book.catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hA)
          (hMK (starts_mem hk)) fun T hT hTd η hη ↦ ?_
        have := hL.exists_covers_or_bounds (hd.mono hMK) (hW.trans h1.symm) (hMK hj) hJ hR hT hc he
          (hW.symm ▸ hrefl) hTd (hW.symm ▸ hto (B.index_lt hβ) hK hβc hk) (hW.symm ▸ hη)
        rwa [hW] at this
      · exact hnn β hm hK fun C hC hCI ↦ Book.no_new_settles hβ hgood hG hK hIF hS hC hCI
      · exact unbounded_succ hd.Z hd.F hA hβ hgood hG hK (hS hβc)
    · exact hnn β hm hK fun C hC hCI ↦ Book.no_new_bad hβ hgood hG hK hIF hC hCI
  · refine hfrom hα hG fun k hk ↦ ?_
    by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := Book.no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF hFc
        (code_mem (hMG hW1) (hMG hd.Z) (hMG hd.F) (hMG hI) (hMG hA) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (hto _ hK (ih β hβ _ _ hK) hk).of_code (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI)
        (hMK hA) (hMK (starts_mem hk)) hEI hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact Book.catchesLabelled_limit hd.Z hα h0 hlim hK hKc hKα hcof hG
        fun β hβ hK ↦ hto _ hK (ih β hβ _ _ hK) hk

/-- There is an iteration whose stages are nice, or are labelled stages if the family is unbounded
with labels. The second case occurs at arbitrarily late stages. -/
theorem exists_iteration {M₀ : CTM.{u}} (hM : M₀.carrier ⊆ M.carrier) (hGCH : GCHIn M.carrier)
    {d : EscapeData.{u}} (hd : d.In M.carrier) (hdW : d.W = aleph1In M.carrier)
    (hdZ : d.Z = powersetIn M₀.carrier ZFSet.omega)
    (hdF : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega)
    {I : ZFSet.{u}} (hI : I ∈ M.carrier) (s : Prop) (hA : A ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) A)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ A) :
    ∃ B : Book M, B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
        (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
            (B.rel hβ K)) ∨
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
            LabelledStage (M.extend _ hK).carrier (aleph1In M.carrier)
              (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F
                (B.rel hβ K)) ∧
      ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
          LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F →
            LabelledStage (M.extend _ hK).carrier (aleph1In M.carrier)
              (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F
                (B.rel hα K) := by
  have hCH := gchIn_implies_chIn hGCH
  have hW := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA' := prod_mem hW (prod_mem hω hω)
  obtain ⟨Φ, hΦ, hspec⟩ := exists_property.{u}
  have hiff {B : Book M} {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    hspec (M.extend _ hK).carrier R (aleph1In M.carrier) _ A d.Z d.F (hMK hA') (hMK hA) (hMK hd.Z)
      (hMK hd.F)
  obtain ⟨B, hB, hBr, hBl⟩ := Book.exists_nice_or (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := I) M hGCH s (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem hW, hI, omega_mem, empty_mem _,
        prod_mem hd.W hI⟩) hdW hΦ
    (p := params (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega)) A d.Z d.F)
    (pair_mem hω (pair_mem (singleton_mem (empty_mem _)) (pair_mem hA' (pair_mem hA
      (pair_mem hd.Z hd.F))))) fun B α hα K hK ↦ by
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
        ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
      by_cases hu : LabelledUnbounded (M.extend _ hK).carrier (aleph1In M.carrier) A d.Z d.F
      · obtain ⟨R, hR, hRs, h⟩ := exists_labelledStage (hM.trans hMK) (B.chIn_stage hCH hα hK)
          (hMK hA) (h1.symm ▸ hinc) hdown hmono (by rw [h1, ← hdZ, ← hdF]; exact hu)
        rw [h1] at hRs h
        rw [← hdZ, ← hdF] at h
        exact ⟨R, hR, hRs, (hiff hα hK R).mpr fun _ ↦ h⟩
      · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, (hiff hα hK ∅).mpr fun h ↦ (hu h).elim⟩
  refine ⟨B, hBr, fun β hβ ↦ (hB β hβ).imp_right fun h K hK ↦ (hiff hβ hK _).mp (h K hK),
    fun γ hγ ↦ ?_⟩
  obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ (hiff hα hK _).mp (h K hK)⟩

end TopologyByExample.Forcing.CanjarQSet
