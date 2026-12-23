/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.StageSplits
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.CohenSplit
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.TowerKeeps
import TopologyByExample.Forcing.IndependentSplitting.LimitStep
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.QSetIteration.NoNew

/-!
# Unfilled towers in finite support iterations

Consider an iteration with finite supports of length `ω₂` such that each iterand either has no name
for a filler of an unfilled tower of functions (`NoFill`), or is the poset of the tower of a coded
run along earlier stages (`TowerStage`). Let the iterand at the stage `ν` be of the first kind. Then
towers of the stage `ν` without fillers have no fillers at all later stages (`unfilled_stage`). The
condition on `ν` is needed, since the poset of a tower adds a filler for a tower of its own stage.

At a limit with a countable cofinal set each term of the tower is forced into the filler, up to a
finite set, by a condition which belongs to one of countably many earlier stages. So a single one of
these stages contains a filler. At other limits no real is added.

If in addition iterands equivalent to Cohen forcing occur at arbitrarily late stages, then the last
model splits the unfilled towers of all stages with iterands of the first kind (`splitsStages`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {S α β ν : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- If the iterand at the stage `β` is used, then it has no names for fillers of unfilled
towers. -/
@[expose] def Harmless (β : ZFSet.{u}) : Prop :=
  ∀ hβ : β ∈ aleph2In M.carrier, B.Good β →
    NoFill (St hG (B.index_lt hβ)) (aleph1In M.carrier) (B.rel hβ (B.res G β))

/-- The stage `β` has uncountable cofinality, and its iterand is equivalent to the poset of the
tower of a coded run along earlier stages. -/
@[expose] def TowerStage (β : ZFSet.{u}) : Prop :=
  ∃ hβ : β ∈ aleph2In M.carrier, CountablyBounded M.carrier β ∧ ∃ m F ε C U π,
    CofinalSeq M.carrier β m ∧
      Filtration (St hG (B.index_lt hβ)) (fun ε ↦ stage hG (apply m ε)) ∧
        CodedRun (St hG (B.index_lt hβ)) (fun ε ↦ stage hG (apply m ε)) F ε C U ∧
          TowerRel (St hG (B.index_lt hβ)) (aleph1In M.carrier) (B.rel hβ (B.res G β)) U π

/-- Each iterand has no names for fillers or is the poset of a tower along earlier stages. -/
@[expose] def KeepsTowers : Prop :=
  ∀ β ∈ aleph2In M.carrier, Harmless hG β ∨ TowerStage hG β

/-- Iterands equivalent to Cohen forcing occur at arbitrarily late stages. -/
@[expose] def CohenStages : Prop :=
  ∀ ν ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, ν ⊆ β ∧ B.Good β ∧
    ∃ e, CohenRel (St hG (B.index_lt hβ)) (aleph1In M.carrier) (B.rel hβ (B.res G β)) e

theorem Unfilled.congr {N N' V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (h : aleph1In N = aleph1In N') (hu : Unfilled N V S) : Unfilled N' V S := by
  unfold Unfilled at hu ⊢
  rwa [← h]

theorem Unfilled.anti {N V V' : Set ZFSet.{u}} [TransitiveModel N] (h : V ⊆ V')
    (hu : Unfilled N V' S) : Unfilled N V S := fun r hr ↦ hu r (h hr)

theorem _root_.TopologyByExample.TrivialAutomorphisms.FunTower.of_eq {V V' : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel V'] (h : V = V') (hS : FunTower V S) : FunTower V' S := by
  subst h
  exact hS

theorem Unfilled.of_eq {V V' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel V']
    (h : V = V') (hS : Unfilled V V S) : Unfilled V' V' S := by
  subst h
  exact hS

/-- Tower stages keep the unfilled towers of earlier stages. -/
theorem TowerStage.unfilled (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β) (hT : TowerStage hG β)
    (hν : B.Index ν) (hνβ : ν ∈ β) (hS : FunTower (St hG hν) S)
    (hE : ∀ γ, ∀ hγ : γ ∈ β, ν ⊆ γ →
      Unfilled (St hG hν) (St hG (B.index_of_mem (B.index_lt hβ) hγ)) S) :
    Unfilled (St hG hν) (St hG (B.index_succ hβ)) S := by
  obtain ⟨hβ', -, m, F, ε, C, U, π, hm, hN, hR, hπ⟩ := hT
  have h1 := aleph1_st hG (B.index_lt hβ)
  obtain ⟨δ₀, hδ₀, hνδ⟩ := hm.cofinal ν hνβ
  refine Unfilled.congr (h1.trans (aleph1_st hG hν).symm) <|
    hR.unfilled hN (isGenExt_succ hG hβ hg) hπ (δ₀ := δ₀) (h1.symm ▸ hδ₀) fun η hη hs ↦ ?_
  rw [h1] at hη
  have hmη := apply_mem_codomain hm.func hη
  have hν' : ν ⊆ apply m η := fun x hx ↦ hm.mono hβ hδ₀ hη hs
    (((B.index_ordinal (B.index_lt hβ)).mem (apply_mem_codomain hm.func hδ₀)).isTransitive _
      hνδ hx)
  have hi := B.index_of_mem (B.index_lt hβ) hmη
  have h2 : aleph1In (St hG hν) = aleph1In (St hG hi) :=
    (aleph1_st hG hν).trans (aleph1_st hG hi).symm
  have he : St hG hi = stage hG (apply m η) := (stage_eq hG (hm.apply_mem hβ hη)).symm
  exact ⟨(hS.up (st_mono hG hi hν hν') h2.symm).of_eq he,
    ((hE _ hmη hν').congr h2).of_eq he⟩

/-- Stages whose bookkeeping entry is not used add no reals. -/
theorem real_of_bad (hβ : β ∈ aleph2In M.carrier) (hg : ¬ B.Good β) {r : Set (ℕ × ℕ)}
    (hr : FilterMiller.Real (St hG (B.index_succ hβ)) r) :
    FilterMiller.Real (St hG (B.index_lt hβ)) r := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hres := res_res (B := B) (G := G) hi hil fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have key : ∀ K, B.res (B.res G (insert β β)) β = K → ∀ hK : IsGeneric (B.poset hil) K,
      st r ∈ (M.extend _ hK).carrier := by
    rintro K rfl hK
    exact no_new_bad hβ hg (res_gen hG hi) hK omega_mem hr (st_subset r)
  exact key _ hres (res_gen hG hil)

/-- Reals at limits of uncountable cofinality appear at earlier stages. -/
theorem real_of_limit (hα : B.Index α) (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α)
    (hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ)
    {r : Set (ℕ × ℕ)} (hr : FilterMiller.Real (St hG hα) r) :
    ∃ β, ∃ hβ : β ∈ α, FilterMiller.Real (St hG (B.index_of_mem hα hβ)) r := by
  obtain ⟨β, hβ, hK, h⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno (res_gen hG hα)
    omega_mem isCountableIn_omega hr (st_subset r)
  have hβ' := B.index_of_mem hα hβ
  have hres := res_res (B := B) (G := G) hα hβ' (B.subset_of_mem hα hβ)
  have key : ∀ K, B.res (B.res G α) β = K → ∀ hK' : IsGeneric (B.poset hβ') K,
      st r ∈ (M.extend _ hK').carrier := by
    rintro K rfl hK'
    exact h
  exact ⟨β, hβ, key _ hres (res_gen hG hβ')⟩

/-- **Limits of countable cofinality.** -/
theorem unfilled_limit (hν : B.Index ν) (hS : FunTower (St hG hν) S) (hα : B.Index α)
    (hνα : ν ∈ α) (hlim : ∀ β ∈ α, insert β β ∈ α) {K : ZFSet.{u}} (hK : K ∈ M.carrier)
    (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α) (hcof : ∀ γ ∈ α, ¬ K ⊆ γ)
    (hE : ∀ γ, ∀ hγ : γ ∈ α, ν ⊆ γ →
      Unfilled (St hG hν) (St hG (B.index_of_mem hα hγ)) S) :
    Unfilled (St hG hν) (St hG hα) S := by
  intro r hr hri
  by_contra! hno
  have hs := B.subset_of_mem hα hνα
  have hX := isGenExt_quot hG hν hα hs
  have hαo := B.index_ordinal hα
  have h1 : aleph1In (St hG hα) = aleph1In (St hG hν) := hX.aleph1_eq
  obtain ⟨Y, hY, hm, hT, -⟩ := hX.exists_consistent hr hri
  have hP := hX.P_mem
  have hR := hX.R_mem
  -- the part of the filler which is forced at an earlier stage
  let U (β : ZFSet.{u}) : Set (ℕ × ℕ) := {p | ∃ q ∈ gs (G := G) hα, dom q ⊆ β ∧
    p ∈ forced (quot G hν α) (fsIterLe M.carrier B.f α) Y q}
  have hU : STerm (St hG hα) (fun ρ ↦ U (ρ 0)) := by
    have h := mem_forced_def (hX.subset_model hP) (hX.subset_model hR) (hX.subset_model hY) 1 0
    have hg := gs_mem hG hα
    have h' : DefinablePred (St hG hα) (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ gs (G := G) hα,
        dom q ⊆ ρ 1 ∧ de (ℕ × ℕ) (ρ 0) ∈ forced (quot G hν α) (fsIterLe M.carrier B.f α) Y q) := by
      zfdef [h]
    exact h'
  have hMN := ground_subset hG hα
  obtain ⟨β, hβ, h⟩ := (hS.up hX.subset_model h1).exists_single (hMN hK)
    (let ⟨f, hf, h⟩ := hKc; ⟨f, hMN hf, h⟩) hU fun ξ hξ ↦ by
    rw [h1] at hξ
    obtain ⟨q, hq, hqf⟩ := hX.exists_forced hY hm hT (hS.real hξ) (hno ξ hξ)
    obtain ⟨γ, hγ, -, hb⟩ := exists_bound_lim hα hlim hνα (dom_finite hα hq.2)
      (fun x hx ↦ dom_subset hα hq.2 hx)
    obtain ⟨β, hβK, hβγ⟩ : ∃ β ∈ K, β ∉ γ := by
      by_contra! h
      exact hcof γ hγ h
    have hγβ : γ ⊆ β := by
      rcases (hαo.mem hγ).mem_trichotomous (hαo.mem (hKα hβK)) with h | rfl | h
      exacts [(hαo.mem (hKα hβK)).isTransitive _ h, fun _ h ↦ h, (hβγ h).elim]
    exact ⟨β, hβK, hqf.subset fun p ⟨hp, hpU⟩ ↦ ⟨hp, fun h ↦
      hpU ⟨q, (mem_gs hG hα).mpr hq, fun x hx ↦ hγβ (hb x hx), h⟩⟩⟩
  have hβα := hKα hβ
  obtain ⟨γ, hγ, hνγ, hβγ⟩ : ∃ γ ∈ α, ν ⊆ γ ∧ β ⊆ γ := by
    rcases (hαo.mem hνα).mem_trichotomous (hαo.mem hβα) with h | rfl | h
    exacts [⟨β, hβα, (hαo.mem hβα).isTransitive _ h, fun _ h ↦ h⟩,
      ⟨ν, hνα, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨ν, hνα, fun _ h ↦ h, (hαo.mem hνα).isTransitive _ h⟩]
  have hγi := B.index_of_mem hα hγ
  have hγs := B.subset_of_mem hα hγ
  have hsub := st_mono hG hγi hν hνγ
  let U' : Set (ℕ × ℕ) := {p | ∃ q ∈ gs (G := G) hγi,
    p ∈ forced (quot G hν α) (fsIterLe M.carrier B.f α) Y q}
  have hU' : FilterMiller.Real (St hG hγi) U' := by
    have h := mem_forced_def (hsub hP) (hsub hR) (hsub hY) 1 0
    have hg := gs_mem hG hγi
    have h' : DefinablePred (St hG hγi) (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ gs (G := G) hγi,
        de (ℕ × ℕ) (ρ 0) ∈ forced (quot G hν α) (fsIterLe M.carrier B.f α) Y q) := by zfdef [h]
    exact STerm.real (.setOf (P := fun p _ ↦ p ∈ U') h')
  have hUr : U' ⊆ r := by
    rintro p ⟨q, hq, hp⟩
    obtain ⟨h2, h3⟩ := (mem_gs hG hγi).mp hq
    exact hX.forced_subset hY hT ⟨h2, domain_mono hα hγi hγs h3⟩ hp
  obtain ⟨ξ, hξ, h2⟩ := hE γ hγ hνγ _ hU' (hri.mono hUr)
  refine h2 ((h ξ (h1 ▸ hξ)).subset fun p ⟨hp, hpU⟩ ↦ ⟨hp, fun ⟨q, hq, hqd, h3⟩ ↦ hpU ⟨q, ?_, h3⟩⟩)
  obtain ⟨h4, h5⟩ := (mem_gs hG hα).mp hq
  exact (mem_gs hG hγi).mpr ⟨h4, (mem_fsDomain_iff_dom_subset (B.index_mem hγi) (B.index_mem hα)
    hγs).mpr ⟨h5, fun _ h ↦ hβγ (hqd h)⟩⟩

/-- **Unfilled towers stay unfilled.** -/
theorem unfilled_stage (hB : KeepsTowers hG) (hν : B.Index ν) (hZ : Harmless hG ν)
    (hS : FunTower (St hG hν) S)
    (hu : Unfilled (St hG hν) (St hG hν) S) (α : ZFSet.{u}) : ∀ hα : B.Index α, ν ⊆ α →
      Unfilled (St hG hν) (St hG hα) S := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα hs
  have hαo := B.index_ordinal hα
  have hνo := B.index_ordinal hν
  rcases hνo.mem_trichotomous hαo with hνα | rfl | hαν
  · -- earlier stages have no filler
    have hearly (β) (hβ : β ∈ α) : Unfilled (St hG hν) (St hG (B.index_of_mem hα hβ)) S := by
      have hβi := B.index_of_mem hα hβ
      rcases hνo.mem_trichotomous (hαo.mem hβ) with h | h | h
      · exact ih β hβ hβi ((hαo.mem hβ).isTransitive _ h)
      · exact ih β hβ hβi (h ▸ fun _ h ↦ h)
      · exact hu.anti (st_mono hG hν hβi (hνo.isTransitive _ h))
    rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
    · exact (ZFSet.notMem_empty _ hνα).elim
    · have hβi := B.index_lt hβ
      have h1 := hearly β (ZFSet.mem_insert _ _)
      have hνβ : ν ⊆ β := by
        rcases ZFSet.mem_insert_iff.mp hνα with rfl | h
        exacts [fun _ h ↦ h, (B.index_ordinal hβi).isTransitive _ h]
      have h2 : aleph1In (St hG hν) = aleph1In (St hG hβi) :=
        (aleph1_st hG hν).trans (aleph1_st hG hβi).symm
      by_cases hg : B.Good β
      · have hF (h : Harmless hG β) : Unfilled (St hG hν) (St hG hα) S :=
          ((h hβ hg).unfilled (isGenExt_succ hG hβ hg)
            (hS.up (st_mono hG hβi hν hνβ) h2.symm) (h1.congr h2)).congr h2.symm
        rcases ZFSet.mem_insert_iff.mp hνα with rfl | hνβ'
        · exact hF hZ
        · exact (hB β hβ).elim hF fun h ↦ h.unfilled hG hβ hg hν hνβ' hS
            fun γ hγ _ ↦ hearly γ (ZFSet.mem_insert_of_mem _ hγ)
      · exact fun r hr ↦ h1 r (real_of_bad hG hβ hg hr)
    · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
      · intro r hr
        obtain ⟨β, hβ, hr'⟩ := real_of_limit hG hα h0 hlim hno hr
        exact hearly β hβ r hr'
      · push Not at hno
        obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
        exact unfilled_limit hG hν hS hα hνα hlim hK hKc hKα hcof fun γ hγ _ ↦ hearly γ hγ
  · exact hu
  · exact (ZFSet.mem_irrefl _ (hs hαν)).elim

/-- Successor stages are not tower stages. -/
theorem harmless_succ (hB : KeepsTowers hG) (hβ : insert β β ∈ aleph2In M.carrier) :
    Harmless hG (insert β β) := by
  refine (hB _ hβ).resolve_right fun ⟨_, hb, _⟩ ↦ ?_
  have hβM : β ∈ M.carrier := trans (trans aleph2In_mem hβ) (ZFSet.mem_insert _ _)
  obtain ⟨γ, hγ, h⟩ := hb {β} (singleton_mem hβM)
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ZFSet.mem_insert _ _) (isCountableIn_singleton hβM)
  have h1 := h (ZFSet.mem_singleton.mpr rfl)
  rcases ZFSet.mem_insert_iff.mp hγ with rfl | h2
  exacts [ZFSet.mem_irrefl _ h1, ZFSet.mem_asymm h1 h2]

/-- **Splitting of the unfilled towers of all stages with harmless iterands.** -/
theorem splitsStages (hB : KeepsTowers hG) (hC : CohenStages hG) :
    SplitsStages hG (Harmless hG) := by
  intro ν hν _ hZ S hS hu A hA hm hexh hd
  have hνi := B.index_lt hν
  have hu' : Unfilled (St hG hνi) (St hG hνi) S := fun r hr hri ↦ by
    obtain ⟨ξ, hξ, h⟩ := hu r hr hri
    exact ⟨ξ, hξ, fun hf ↦ h (hf.subset fun p hp ↦ ⟨hp.1, hp.2.2⟩)⟩
  obtain ⟨β, hβ, hνβ, hg, e, he⟩ := hC ν hν
  have hβi := B.index_lt hβ
  have hi := B.index_succ hβ
  have hsub := st_mono hG hβi hνi hνβ
  have hsucc := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 _ hβ
  have h1 : aleph1In (St hG hνi) = aleph1In (St hG hβi) :=
    (aleph1_st hG hνi).trans (aleph1_st hG hβi).symm
  have h2 : aleph1In (St hG hi) = aleph1In (St hG hβi) :=
    (aleph1_st hG hi).trans (aleph1_st hG hβi).symm
  have hSβ := hS.up hsub h1.symm
  have hX := isGenExt_succ hG hβ hg
  have htop := st_mono hG B.index_top hi (B.index_subset hi)
  obtain ⟨c, c', hc, hc', hcd, ho, ho', hcu, hcu'⟩ := exists_split_cohen hX he
    (exists_filter_succ hG hβ) (hsub hA) hm hexh hSβ
    ((unfilled_stage hG hB hνi hZ hS hu' β hβi hνβ).congr h1) fun ξ hξ ↦ hd ξ (h1 ▸ hξ)
  have key {c : Set ℕ} (hc : FilterMiller.Real (St hG hi) c)
      (hcu : UnfilledOn (St hG hβi) (St hG hi) S c) :
      UnfilledOn (St hG hνi) (St hG B.index_top) S c := by
    obtain ⟨S', hS', hterm⟩ := (hSβ.up hX.subset_model h2).exists_restrict hc
    have h3 : Unfilled (St hG hi) (St hG hi) S' := fun r hr hri ↦ by
      obtain ⟨ξ, hξ, h⟩ := hcu r hr hri
      have hξ' : ξ ∈ aleph1In (St hG hi) := h2 ▸ hξ
      exact ⟨ξ, hξ', fun hf ↦ h (hf.subset fun p hp ↦
        ⟨(hterm ξ hξ').symm ▸ ⟨hp.1, hp.2.1⟩, hp.2.2⟩)⟩
    intro r hr hri
    obtain ⟨ξ, hξ, h⟩ := unfilled_stage hG hB hi (harmless_succ hG hB hsucc) hS' h3 _ B.index_top
      (B.index_subset hi) r hr hri
    refine ⟨ξ, h1.symm ▸ h2 ▸ hξ, fun hf ↦ h (hf.subset fun p ⟨hp, hpr⟩ ↦ ?_)⟩
    rw [hterm ξ hξ] at hp
    exact ⟨hp.1, hp.2, hpr⟩
  exact ⟨c, c', htop hc, htop hc', hcd, ho, ho', key hc hcu, key hc' hcu'⟩

end TopologyByExample.TrivialAutomorphisms
