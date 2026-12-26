/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
public import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Layer025

/-!
# Every relation of the class is used

Let `R` be a relation on `ω₁` in the extension by the whole iteration which belongs to the class
used by the bookkeeping. Then some stage uses `R`, and the stage can be taken so late that a given
set of size at most `ℵ₁` has already been added.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {d : EscapeData.{u}} {Fn I : ZFSet.{u}} {s : Prop}

/-- The full relation on `ω₁` belongs to the class. -/
private theorem nice_prod {N : Set ZFSet.{u}} [TransitiveModel N] (hd : d.In N)
    (h0W : ∅ ∈ d.W) (h0Z : ∅ ∈ d.Z) (h0F : ∅ ∈ d.F) (hFn : ∀ A ∈ Fn, A ⊆ d.W) :
    Nice d Fn I s N (ZFSet.prod d.W d.W) := by
  have h0 := empty_mem N
  have h1 : (insert ∅ ∅ : ZFSet.{u}) ∈ N := insert_mem h0 h0
  have hfun {Y : ZFSet.{u}} (hY : ∅ ∈ Y) : ZFSet.IsFunc d.W Y (ZFSet.prod d.W (insert ∅ ∅)) := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_insert _ _⟩,
      fun y hy ↦ ?_⟩⟩
    · obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain rfl : y = ∅ := (ZFSet.mem_insert_iff.mp hy).resolve_right (ZFSet.notMem_empty y)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hY⟩
    · exact (ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp hy).2).resolve_right
        (ZFSet.notMem_empty y)
  refine ⟨_, prod_mem hd.W h1, _, prod_mem hd.W h1, ⟨fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
    fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, h0W⟩, fun ξ hξ η _ ζ hζ _ _ ↦
      ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩, fun A _ hA ↦ ?_⟩, .inl ⟨⟨hfun ZFSet.omega_zero, hfun h0Z,
        fun ζ hζ η _ _ n _ _ z _ _ ↦ ⟨∅, h0F, fun n hn ↦ (ZFSet.notMem_empty n hn).elim,
          fun ξ hξ _ z' _ _ _ ↦ ⟨∅, h0W, ZFSet.pair_mem_prod.mpr ⟨h0W, hζ⟩,
            ZFSet.pair_mem_prod.mpr ⟨h0W, hξ⟩⟩⟩⟩, fun n _ A hA _ ↦ ⟨∅, h0W, fun ξ hξ ↦
              ZFSet.pair_mem_prod.mpr ⟨h0W, hFn A hA hξ⟩⟩⟩⟩
  by_cases h : ∃ p, p ∈ A
  · obtain ⟨p, hp⟩ := h
    refine ⟨p, (hA p hp).1, fun ξ hξ ↦ ?_⟩
    by_cases hpξ : p = ξ
    · exact hpξ ▸ ZFSet.mem_irrefl p
    · exact ((hA p hp).2 ξ hξ hpξ ⟨∅, h0W, ZFSet.pair_mem_prod.mpr ⟨h0W, (hA p hp).1⟩,
        ZFSet.pair_mem_prod.mpr ⟨h0W, (hA ξ hξ).1⟩⟩).elim
  · exact ⟨∅, h0W, fun ξ hξ ↦ (h ⟨ξ, hξ⟩).elim⟩

private theorem isName_mono {P Q τ : ZFSet.{u}} (h : P ⊆ Q) (hτ : IsName P τ) : IsName Q τ := by
  have h' : ∀ (o : Ordinal.{u}) (τ : ZFSet.{u}), τ.rank = o → IsName P τ → IsName Q τ := by
    intro o
    induction o using WellFoundedLT.induction with | _ o ih
    intro τ hr hτ
    refine isName_iff.mpr fun z hz ↦ ?_
    obtain ⟨σ, p, rfl, hp, hσ⟩ := isName_iff.mp hτ z hz
    refine ⟨σ, p, rfl, h hp, ih σ.rank ?_ σ rfl hσ⟩
    have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := by unfold ZFSet.pair; simp
    exact hr ▸ ((ZFSet.rank_lt_of_mem h1).trans (ZFSet.rank_lt_of_mem h2)).trans
      (ZFSet.rank_lt_of_mem hz)
  exact h' _ τ rfl hτ

namespace Book

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

/-- A name of a relation on `ω₁` which is forced to belong to the class gives a stage which uses its
relation. -/
theorem good_of_nice (hW : d.W = aleph1In M.carrier) {α F : ZFSet.{u}} (hα : B.Index α)
    (hF : F ∈ fsNicePreorders M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset hα) K, Nice d Fn I s (M.extend _ hK).carrier
      (fsEvalRel M.carrier F (genericSet (B.poset hα) K))) :
    FSStageGood M.carrier α (fsIterLe M.carrier B.f α) F := by
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) F := by
    refine (fsIter_isPreorder_iff M B.mem B.func hα hF).mpr fun K hK ↦ ?_
    obtain ⟨c, -, e, -, hb, -⟩ := h K hK
    refine ⟨fun ξ hξ ↦ hb.refl ξ (hW ▸ hξ), fun ξ hξ ↦ hb.top ξ (hW ▸ hξ), fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hb.trans ξ (hW ▸ hξ) η (hW ▸ hη) ζ (hW ▸ (mem_fsEvalRel.mp h2).2.1) h1 h2
  have hccc := fsIter_hasCCC M B.mem B.func α hα
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func hα hF hpre hccc).mpr fun K hK A hA hanti ↦ ?_⟩
  obtain ⟨c, -, e, -, hb, -⟩ := h K hK
  by_contra hc
  have hu := (unbounded_aleph1_iff_not_isCountableIn_ext M _ hccc hK hA hanti.1).mpr hc
  obtain ⟨γ, hγ, hγA⟩ := hb.bounded A hA fun p hp ↦ ⟨hW ▸ hanti.1 hp, fun q hq hpq ⟨ρ, hρ, h1, h2⟩ ↦
    hanti.2 p hp q hq hpq ⟨ρ, by rw [hW] at hρ; exact hρ, h1, h2⟩⟩
  obtain ⟨ξ, hξ, hγξ⟩ := hu γ (hW ▸ hγ)
  exact hγA ξ hξ hγξ

/-- Extensions by earlier stages are contained in extensions by later stages. -/
theorem extend_mono {α β : ZFSet.{u}} (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hK : IsGeneric (B.poset hβ) (B.res G β)) :
    (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
  fsIter_extend_subset B.mem B.func hα hβ hs hK hG rfl

/-- Restricting twice is restricting to the smaller stage. -/
theorem res_res {β γ : ZFSet.{u}} (hγ : B.Index γ) (hβ : B.Index β) (hs : β ⊆ γ) :
    B.res (B.res G γ) β = B.res G β :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, domain_mono hγ hβ hs h.2⟩, h.2⟩⟩

/-- Extensions by the restrictions of one generic filter increase with the stage. -/
theorem stage_mono {β γ : ZFSet.{u}} (hγ : B.Index γ) (hβ : B.Index β) (hs : β ⊆ γ)
    (hK : IsGeneric (B.poset hγ) (B.res G γ)) (hK' : IsGeneric (B.poset hβ) (B.res G β)) :
    (M.extend _ hK').carrier ⊆ (M.extend _ hK).carrier :=
  fsIter_extend_subset B.mem B.func hγ hβ hs hK' hK (res_res hγ hβ hs)

/-- Two proper stages have a common upper bound. -/
theorem exists_max {β γ : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hγ : γ ∈ aleph2In M.carrier) :
    ∃ δ ∈ aleph2In M.carrier, β ⊆ δ ∧ γ ⊆ δ := by
  have ho := isOrdinal_aleph2In (M := M.carrier)
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hβ) (ho.mem hγ) with h | rfl | h
  exacts [⟨γ, hγ, (ho.mem hγ).isTransitive _ h, fun _ h ↦ h⟩, ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩,
    ⟨β, hβ, fun _ h ↦ h, (ho.mem hβ).isTransitive _ h⟩]

/-- Finitely many sets of size at most `ℵ₁` belong to a common proper initial extension. -/
theorem exists_stage_forall (hG : IsGeneric (B.poset B.index_top) G) (l : List ZFSet.{u})
    (hl : ∀ X ∈ l, X ∈ (M.extend _ hG).carrier ∧ ∃ J ∈ M.carrier,
      HasInjectionIn M.carrier J (aleph1In M.carrier) ∧ X ⊆ J) :
    ∃ γ, ∃ hγ : γ ∈ aleph2In M.carrier,
      ∀ hK : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ),
        ∀ X ∈ l, X ∈ (M.extend _ hK).carrier := by
  have h02 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  induction l with
  | nil => exact ⟨∅, h02, fun _ X hX ↦ (List.not_mem_nil hX).elim⟩
  | cons X l ih =>
    obtain ⟨γ, hγ, h⟩ := ih fun X hX ↦ hl X (.tail _ hX)
    obtain ⟨hX, J, hJ, hJ1, hXJ⟩ := hl X (.head _)
    obtain ⟨β, hβ, hK, hXβ⟩ := no_new_limit B.index_top
      (fun h ↦ ZFSet.notMem_empty _ (h ▸ h02)) (fun β hβ ↦ succ_mem_aleph2In hβ) aleph1In_mem
      (omega_subset_alephNatIn 1) (fun K hK hK1 hKs ↦
        exists_bound_of_hasInjectionIn_aleph1_aleph2 hK hKs hK1) hG hJ hJ1 hX hXJ
    obtain ⟨δ, hδ, hβδ, hγδ⟩ := exists_max hβ hγ
    refine ⟨δ, hδ, fun hKδ Y hY ↦ ?_⟩
    have hs := isOrdinal_aleph2In.isTransitive _ hγ
    rcases List.mem_cons.mp hY with rfl | hY
    · exact stage_mono (B.index_lt hδ) (B.index_lt hβ) hβδ hKδ hK hXβ
    · exact stage_mono (B.index_lt hδ) (B.index_lt hγ) hγδ hKδ
        (res_generic B.index_top (B.index_lt hγ) hs hG) (h _ Y hY)

/-- A name for the relation which is `ρ` when `p₁` is in the generic filter and the full relation
otherwise. -/
private theorem exists_conditioned_name {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {ρ p₁ : ZFSet.{u}} (hρ : ρ ∈ M.carrier) (hρn : IsName (fsDomain M.carrier γ) ρ)
    (hp₁ : p₁ ∈ fsDomain M.carrier γ) :
    ∃ F ∈ fsNicePreorders M.carrier,
      (∀ a ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), ∀ t ∈ apply F a,
        t ∈ fsDomain M.carrier γ) ∧
      ∀ K, IsGeneric (B.poset (B.index_lt hγ)) K → ∀ a,
        a ∈ fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hγ)) K) ↔
          a ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧ (p₁ ∈ K → a ∈ val K ρ) := by
  have hi := B.index_lt hγ
  have hW := aleph1In_mem (M := M.carrier)
  have hWW := prod_mem hW hW
  have h0 := empty_mem M.carrier
  have hPM := (B.poset hi).P_mem
  obtain ⟨E, hE, hEf, hEt⟩ := exists_forcing_relation M (B.poset hi) (names := [ρ])
    (consts := [p₁]) ((PureDelta0.mem 3 1).imp (PureDelta0.mem 0 2)).toPureFormula hWW
    (by simpa using ⟨hρ, hρn⟩) (by simpa using trans hPM hp₁)
  -- The name consisting of the forced pairs.
  let Q (z : ZFSet.{u}) := ∃ a ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
    ∃ p ∈ fsDomain M.carrier γ, ∃ c ∈ M.carrier, c = check ∅ a ∧ z = ZFSet.pair c p ∧
      ZFSet.pair p a ∈ E
  have hQ : Definable1 M.carrier Q := by
    have h1 : DefinablePred M.carrier (fun ρ ↦ ZFSet.pair (ρ 1) (ρ 2) ∈ E) :=
      (Delta0Pred.pair_mem_const trans nonempty hE 1 2).toDefinable
    exact (DefinablePred.bex_const trans hWW (DefinablePred.bex_const trans hPM
      (DefinablePred.ex (((definable2_check h0).reindex (fun | 0 => 2 | _ => 0)).and
        ((PureDelta0.isPair 0 1 3).toDefinablePred.and h1))))).of_iff fun _ _ ↦ Iff.rfl
  have hck : check ∅ (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) ∈ M.carrier :=
    check_mem h0 hWW
  obtain ⟨τ, hτd⟩ : ∃ τ, τ = ZFSet.sep Q (ZFSet.prod
    (dom (check ∅ (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))))
      (fsDomain M.carrier γ)) := ⟨_, rfl⟩
  have hτ : τ ∈ M.carrier := hτd ▸ sep_mem_of_definable hQ (prod_mem (dom_mem hck) hPM)
  have hτm (z : ZFSet.{u}) : z ∈ τ ↔ Q z := by
    rw [hτd, ZFSet.mem_sep]
    refine ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
    obtain ⟨a, ha, p, hp, c, -, rfl, rfl, -⟩ := h
    exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨∅, mem_check.mpr ⟨a, ha, rfl⟩⟩, hp⟩
  have hτn : IsName (fsDomain M.carrier γ) τ := isName_iff.mpr fun z hz ↦ by
    obtain ⟨a, ha, p, hp, c, -, rfl, rfl, -⟩ := (hτm z).mp hz
    exact ⟨_, p, rfl, hp, isName_check (B.poset hi).one_mem_P a⟩
  have hval (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset hi) K) (a : ZFSet.{u})
      (ha : a ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
      a ∈ val K τ ↔ (p₁ ∈ K → a ∈ val K ρ) := by
    have h1 : (p₁ ∈ K → a ∈ val K ρ) ↔ ∃ p ∈ K, ZFSet.pair p a ∈ E := by
      refine Iff.trans ?_ (hEt K hK a ha)
      exact ⟨fun h hp ↦ h (ZFSet.mem_sep.mp hp).2, fun h hp ↦ h (ZFSet.mem_sep.mpr ⟨hp₁, hp⟩)⟩
    rw [h1, mem_val]
    constructor
    · rintro ⟨σ, p, hσ, hp, he⟩
      obtain ⟨b, -, q, -, c, -, rfl, he', hE⟩ := (hτm _).mp hσ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      have h0K : ∅ ∈ K := hK.one_mem
      rw [val_check h0K] at he
      exact ⟨p, hp, he ▸ hE⟩
    · rintro ⟨p, hp, hE⟩
      exact ⟨check ∅ a, p, (hτm _).mpr ⟨a, ha, p, hK.subset hp, _, check_mem h0 (trans hWW ha), rfl,
        rfl, hE⟩, hp, val_check hK.one_mem a⟩
  obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M (B.poset hi) hWW hτ hτn
  have hAM := antichainsIn_mem (M := M.carrier) (B.poset hi)
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hWW hAM).mp hF
  have hP₂ := fsDomain_mem (aleph2In_mem (M := M.carrier))
  refine ⟨F, (mem_funsIn hWW (cntSubsetsIn_mem hP₂)).mpr ⟨hFM, fun z hz ↦ ?_, hFf.2⟩,
    fun a ha t ht ↦ ((mem_antichainsIn _).mp (apply_mem_codomain hFf ha)).2.1 ht, fun K hK a ↦ ?_⟩
  · obtain ⟨a, ha, S, hS, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn _).mp hS
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_cntSubsetsIn hP₂).mpr ⟨hSM, fun t ht ↦
      domain_mono B.index_top hi (B.index_subset hi) (hSA.1 ht),
      fsIter_hasCCC M B.mem B.func γ hi S hSM hSA⟩⟩
  · rw [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun ha ↦ ?_
    rw [← hval K hK a ha, hFτ a ha K hK]
    exact exists_congr fun t ↦ and_congr_right fun _ ↦ mem_genericSet hK.subset

/-- The conclusion about the bookkeeping function in `Book.exists_nice`. -/
@[expose] def Returns (B : Book M) (d : EscapeData.{u}) (Fn I : ZFSet.{u}) (s : Prop) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier,
    (∀ α, ∀ hα : α ∈ aleph2In M.carrier, γ ∈ α → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        Nice d Fn I s (M.extend _ hK).carrier
          (fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K))) →
    ∃ α ∈ aleph2In M.carrier, γ ∈ α ∧ apply B.f α = F

/-- Semantic bookkeeping. A returned name need only agree with the requested name
in every generic extension of the chosen stage. -/
@[expose] def ReturnsValues (B : Book M) (d : EscapeData.{u}) (Fn I : ZFSet.{u}) (s : Prop) :
    Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier,
    (∀ α, ∀ hα : α ∈ aleph2In M.carrier, γ ∈ α → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        Nice d Fn I s (M.extend _ hK).carrier
          (fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K))) →
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
      IsGeneric (B.poset (B.index_lt hα)) K →
        B.rel hα K = fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K)

/-- Returning the same name suffices to return its value. -/
theorem Returns.values (h : B.Returns d Fn I s) : B.ReturnsValues d Fn I s := by
  intro F hF γ hγ hn
  obtain ⟨α, hα, hγα, he⟩ := h F hF γ hγ hn
  exact ⟨α, hα, hγα, fun _ _ ↦ by rw [rel, he]⟩

/-- Every relation of the class in the last model is used at some stage, and the stage may be taken
so late that a given set `X` of size at most `ℵ₁` belongs to the previous extension. -/
theorem exists_stage (hd : d.In M.carrier) (hW : d.W = aleph1In M.carrier)
    (hZ : HasInjectionIn M.carrier d.Z (aleph1In M.carrier)) (h0Z : ∅ ∈ d.Z) (h0F : ∅ ∈ d.F)
    (hFn : ∀ A ∈ Fn, A ⊆ d.W) (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier)
    (hB : B.ReturnsValues d Fn I s) (hG : IsGeneric (B.poset B.index_top) G) {R c e X J : ZFSet.{u}}
    (hR : R ∈ (M.extend _ hG).carrier) (hRs : R ⊆ ZFSet.prod d.W d.W)
    (hc : c ∈ (M.extend _ hG).carrier) (hcs : c ⊆ ZFSet.prod d.W ZFSet.omega)
    (he : e ∈ (M.extend _ hG).carrier) (hes : e ⊆ ZFSet.prod d.W d.Z)
    (hN : NiceBy d Fn I s (M.extend _ hG).carrier R c e)
    (hX : X ∈ (M.extend _ hG).carrier) (hXJ : X ⊆ J) (hJ : J ∈ M.carrier)
    (hJ1 : HasInjectionIn M.carrier J (aleph1In M.carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, B.Good α ∧ B.rel hα (B.res G α) = R ∧
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
        X ∈ (M.extend _ hK).carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hW1 : HasInjectionIn M.carrier d.W (aleph1In M.carrier) :=
    hasInjectionIn_of_subset hd.W fun _ h ↦ hW ▸ h
  have hω1 : HasInjectionIn M.carrier ZFSet.omega (aleph1In M.carrier) :=
    hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)
  have hprod {A C : ZFSet.{u}} (hA : A ∈ M.carrier) (hC : C ∈ M.carrier) :=
    hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hA hC
  obtain ⟨γ, hγ, hall⟩ := exists_stage_forall hG [R, c, e, X] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨⟨hR, _, prod_mem hd.W hd.W, hprod hd.W hd.W hW1 hW1, hRs⟩,
      ⟨hc, _, prod_mem hd.W omega_mem, hprod hd.W omega_mem hW1 hω1, hcs⟩,
      ⟨he, _, prod_mem hd.W hd.Z, hprod hd.W hd.Z hW1 hZ, hes⟩, hX, J, hJ, hJ1, hXJ⟩)
  have hsub {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : α ⊆ aleph2In M.carrier :=
    isOrdinal_aleph2In.isTransitive _ hα
  have hKγ := res_generic B.index_top (B.index_lt hγ) (hsub hγ) hG
  have hall := hall hKγ
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hall
  obtain ⟨⟨ρ, hρ, hρn, hρR⟩, ⟨ω, hω, hωn, hωc⟩, ⟨ε, hε, hεn, hεe⟩, hXγ⟩ := hall
  have hv {τ : ZFSet.{u}} (hτ : IsName (fsDomain M.carrier γ) τ) (H : Set ZFSet.{u}) :
      val H τ = val (B.res H γ) τ := val_eq_of_inter_eq rfl hτ
  have hPs := domain_mono B.index_top (B.index_lt hγ) (hsub hγ)
  -- A condition forces that the relation belongs to the class with the given witnesses.
  obtain ⟨T, hT, hTi⟩ := exists_niceBy_formula.{u} s 2 3 4 5
  have hT' := hT.and (PureDelta0.ball 2 (PureDelta0.bex 6 (PureDelta0.bex 7
    (PureDelta0.isPair 1 0 2)))).toPureFormula
  have hTi (H : Set ZFSet.{u}) (hH : IsGeneric (B.poset B.index_top) H) :
      T (M.extend _ hH).carrier (genericEnv (fsDomain M.carrier (aleph2In M.carrier)) H ∅ [ρ, ω, ε]
        (niceParams d Fn I)) ↔
        NiceBy d Fn I s (M.extend _ hH).carrier (val H ρ) (val H ω) (val H ε) :=
    hTi d Fn I _ _ fun _ ↦ rfl
  obtain ⟨E, hE, hEf, hEt⟩ := exists_forcing_relation M (B.poset B.index_top)
    (names := [ρ, ω, ε]) hT' (insert_mem (empty_mem M.carrier) (empty_mem M.carrier)) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨⟨hρ, isName_mono hPs hρn⟩, ⟨hω, isName_mono hPs hωn⟩, ⟨hε, isName_mono hPs hεn⟩⟩) hl
  have h0 : (∅ : ZFSet.{u}) ∈ (insert ∅ ∅ : ZFSet.{u}) := ZFSet.mem_insert _ _
  obtain ⟨p₁, hp₁G, hp₁E⟩ := (hEt G hG ∅ h0).mp ⟨(hTi G hG).mpr (by
    rw [hv hρn, hv hωn, hv hεn, hρR, hωc, hεe]
    exact hN), fun a ha ↦ by
      change a ∈ val G ρ at ha
      rw [hv hρn, hρR] at ha
      exact ZFSet.mem_prod.mp (hRs ha)⟩
  have hp₁ := hG.subset hp₁G
  obtain ⟨hp₁M, hp₁s, -, hp₁f⟩ := (mem_fsDomain h2).mp hp₁
  obtain ⟨γ', hγ', hp₁γ'⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (dom_mem hp₁M)
    (fun x hx ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact (ZFSet.pair_mem_prod.mp (hp₁s hy)).1)
    (hasInjectionIn_trans (dom_mem hp₁M) omega_mem h1
      (isCountableIn_of_isFiniteIn (dom_mem hp₁M) hp₁f) hω1)
  obtain ⟨δ, hδ, hγδ, hγ'δ⟩ := exists_max hγ hγ'
  have hδi := B.index_lt hδ
  have hp₁δ : p₁ ∈ fsDomain M.carrier δ := (mem_fsDomain_iff_dom_subset (B.index_mem hδi) h2
    (hsub hδ)).mpr ⟨hp₁, fun x hx ↦ hγ'δ (hp₁γ' hx)⟩
  obtain ⟨F, hF, hFδ, hFval⟩ := exists_conditioned_name (B := B) hδ hρ
    (isName_mono (domain_mono hδi (B.index_lt hγ) hγδ) hρn) hp₁δ
  -- The value of the conditioned name at later stages.
  have hFval' {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hδα : δ ⊆ α) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (a : ZFSet.{u}) :
      a ∈ fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K) ↔
        a ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧ (p₁ ∈ K → a ∈ val K ρ) := by
    have hKδ := res_generic (B.index_lt hα) hδi hδα hK
    have h := hFval _ hKδ a
    have hval : val (B.res K δ) ρ = val K ρ := by
      rw [hv hρn, hv hρn K, res_res (B.index_lt hα |> fun _ ↦ hδi) (B.index_lt hγ) hγδ]
    have hp : p₁ ∈ B.res K δ ↔ p₁ ∈ K := ⟨And.left, fun h ↦ ⟨h, hp₁δ⟩⟩
    rw [hval, hp] at h
    rw [← h]
    simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun ha ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
    rw [mem_genericSet hK.subset, mem_genericSet hKδ.subset]
    exact ⟨fun h ↦ ⟨h, hFδ a ha t ht⟩, And.left⟩
  have h0W : ∅ ∈ d.W := hW ▸ omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hnice : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, δ ∈ α → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Nice d Fn I s (M.extend _ hK).carrier
        (fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K)) := by
    intro α hα hδα K hK
    have hδα := (isOrdinal_aleph2In.mem hα).isTransitive _ hδα
    have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    by_cases hpK : p₁ ∈ K
    · obtain ⟨H, hH, hpH, hHK⟩ := exists_extend B.index_top (B.index_lt hα) (hsub hα) hK
        (hG.subset hp₁G) (restrict_mem_res (B.index_lt hα) (B.index_lt hα) (fun _ h ↦ h) hK hpK).1
      have hfH := ((hEf p₁ ∅).mp hp₁E).2.2 H hH hpH
      have hNH := (hTi H hH).mp hfH.1
      have hvH {τ : ZFSet.{u}} (hτ : IsName (fsDomain M.carrier γ) τ) : val H τ = val K τ := by
        rw [hv hτ, hv hτ K, ← hHK, res_res (B.index_lt hα) (B.index_lt hγ) fun x hx ↦
          hδα (hγδ hx)]
      have hs : (M.extend _ hK).carrier ⊆ (M.extend _ hH).carrier :=
        fsIter_extend_subset B.mem B.func B.index_top (B.index_lt hα) (hsub hα) hK hH hHK
      have hPα := domain_mono (B.index_lt hα) (B.index_lt hγ) fun x hx ↦ hδα (hγδ hx)
      have hRe : fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K) = val H ρ := by
        ext a
        rw [hFval' hα hδα K hK, hvH hρn]
        refine ⟨fun h ↦ h.2 hpK, fun h ↦ ⟨?_, fun _ ↦ h⟩⟩
        rw [← hvH hρn] at h
        exact hW ▸ ZFSet.mem_prod.mpr (hfH.2 a h)
      rw [hRe]
      exact ⟨_, ⟨ω, hω, isName_mono hPα hωn, (hvH hωn).symm⟩, _,
        ⟨ε, hε, isName_mono hPα hεn, (hvH hεn).symm⟩, hNH.anti hs⟩
    · have hRe : fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K) =
          ZFSet.prod d.W d.W := by
        ext a
        rw [hFval' hα hδα K hK, hW]
        exact ⟨And.left, fun h ↦ ⟨h, fun h ↦ (hpK h).elim⟩⟩
      rw [hRe]
      exact nice_prod (hd.mono hMN) h0W h0Z h0F hFn
  obtain ⟨α, hα, hδα, hFα⟩ := hB F hF δ hδ hnice
  have hδα' := (isOrdinal_aleph2In.mem hα).isTransitive _ hδα
  have hK := res_generic B.index_top (B.index_lt hα) (hsub hα) hG
  refine ⟨α, hα, ?_, ?_, fun hK ↦ stage_mono (B.index_lt hα) (B.index_lt hγ)
    (fun x hx ↦ hδα' (hγδ hx)) hK hKγ hXγ⟩
  · refine good_of_nice (Fn := Fn) (I := I) (s := s) hW (B.index_lt hα)
      (name_mem (B := B) hα) fun K hK ↦ ?_
    change Nice d Fn I s _ (B.rel hα K)
    rw [hFα K hK]
    exact hnice α hα hδα K hK
  · ext a
    rw [hFα _ hK, hFval' hα hδα' _ hK]
    have hp : p₁ ∈ B.res G α := ⟨hp₁G, domain_mono (B.index_lt hα) hδi hδα' hp₁δ⟩
    have hval : val (B.res G α) ρ = R := by
      rw [hv hρn, res_res (B.index_lt hα) (B.index_lt hγ) fun x hx ↦ hδα' (hγδ hx), hρR]
    rw [hval]
    exact ⟨fun h ↦ h.2 hp, fun h ↦ ⟨hW ▸ hRs h, fun _ ↦ h⟩⟩

end Book

end TopologyByExample.Forcing
