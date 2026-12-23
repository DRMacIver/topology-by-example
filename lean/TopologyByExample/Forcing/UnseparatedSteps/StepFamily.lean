/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
public import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.TightnessKept.Continuum
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Steps of a tower and sets which meet all rows

Code the pairs `(m, c)`, where `m` is a natural number and `c < 2`, by natural numbers. A set of
codes which contains `(m, 0)` or `(m, 1)` for each `m` describes a set `W` of natural numbers,
where `(m, 1)` stands for `m ∈ W` and `(m, 0)` for `m ∉ W`. For consecutive steps `Y` and `Z` of a
tower consider the set which consists of the codes of `(m, 0)` for `m ∈ Y` and of `(m, 1)` for
`m ∈ Z`. It meets the set of codes describing `W` if and only if `Y` is not contained in `W` or `Z`
is not disjoint from `W`.

If a tower has inseparable steps, then we obtain two classes of steps and a family of such sets,
which contains for each sequence of descriptions a set meeting all of them. Conversely, no set
separates two classes of steps in a model in which there is such a family. The second statement
concerns larger models also, and the families of this kind are kept by many iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel RowHitting Hechler

/-- The row of `m` consists of the codes of `(m, 0)` and `(m, 1)`. -/
@[expose] def pairRows (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun m i ↦ ∃ c ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair m c) i ∈ p)
    ZFSet.omega ZFSet.omega

/-- The function `p` codes the pairs `(m, c)` with `c < 2` by natural numbers. -/
@[expose] def IsCoding (p : ZFSet.{u}) : Prop :=
  IsInjection (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) ZFSet.omega p

/-- The number `i` codes `(m, 0)` for some `m` in the step from `α` to `β`, or `(m, 1)` for some `m`
in the step from `β` to `γ`. -/
@[expose] def CodesSteps (p A α β γ i : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega,
    (ZFSet.pair (ZFSet.pair m ∅) i ∈ p ∧ ZFSet.pair β m ∈ A ∧ ZFSet.pair α m ∉ A) ∨
    (ZFSet.pair (ZFSet.pair m (zfNat.{u} 1)) i ∈ p ∧ ZFSet.pair γ m ∈ A ∧ ZFSet.pair β m ∉ A)

/-- Every member of `F` consists of the codes for two consecutive steps, one in the class `S` and
the other in the class `T`. -/
@[expose] def IsStepFamily (p o A S T F : ZFSet.{u}) : Prop :=
  ∀ B ∈ F, ∃ α ∈ o, ∃ β ∈ o, ∃ γ ∈ o, ZFSet.pair α β ∈ S ∧ ZFSet.pair β γ ∈ T ∧
    ∀ i ∈ ZFSet.omega, i ∈ B ↔ CodesSteps p A α β γ i

section Coding

variable {p m c i : ZFSet.{u}} (hp : IsCoding p)
include hp

theorem IsCoding.exists_code (hm : m ∈ ZFSet.omega.{u}) (hc : c ∈ zfNat.{u} 2) :
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair m c) i ∈ p := by
  obtain ⟨i, hi, -⟩ := hp.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hm, hc⟩)
  exact ⟨i, (ZFSet.pair_mem_prod.mp (hp.1.1 hi)).2, hi⟩

theorem IsCoding.inj {m' c' : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair m c) i ∈ p)
    (h' : ZFSet.pair (ZFSet.pair m' c') i ∈ p) : m = m' ∧ c = c' :=
  ZFSet.pair_inj.mp (hp.2 _ (ZFSet.pair_mem_prod.mp (hp.1.1 h)).1 _
    (ZFSet.pair_mem_prod.mp (hp.1.1 h')).1 i (ZFSet.pair_mem_prod.mp (hp.1.1 h)).2 h h')

theorem nonemptyRows_pairRows : NonemptyRows (pairRows p) := by
  refine ⟨fun z hz ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
  · obtain ⟨i, hi, h⟩ := hp.exists_code hm empty_mem_zfNat_two
    exact ⟨i, hi, Filling.pair_mem_pairSep.mpr ⟨hm, hi, _, empty_mem_zfNat_two, h⟩⟩

end Coding

/-- Every model contains a coding. -/
theorem exists_isCoding (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ p ∈ V, IsCoding p :=
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  isCountableIn_prod omega_mem h2 isCountableIn_omega
    (hasInjectionIn_of_subset h2 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))

theorem pairRows_mem {V : Set ZFSet.{u}} [TransitiveModel V] {p : ZFSet.{u}} (hp : p ∈ V) :
    pairRows p ∈ V := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  exact pairSep_mem (by zfdef) omega_mem omega_mem

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A p : ZFSet.{u}}

/-- **Families from inseparable steps.** In a model in which increasing `ω₁`-towers have inseparable
steps, each such tower has two classes of steps with disjoint intervals and a family of codes for
consecutive steps, which contains for each sequence of sets meeting all rows a set which meets every
member of the sequence. -/
theorem exists_stepFamily (hN : InseparableStepsIn N) (hA : A ∈ N)
    (hT : IsIncreasingTowerOn (aleph1In N) A) (hpN : p ∈ N) :
    ∃ S ∈ N, ∃ T ∈ N, ∃ F ∈ N, AreClasses (aleph1In N) S T ∧
      IsStepFamily p (aleph1In N) A S T F ∧ CatchesRows N ZFSet.omega (pairRows p) F := by
  obtain ⟨g, hg, hgf, Y, hY, hsteps, hsep⟩ := hN A hA hT
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hOo : ZFSet.IsOrdinal (aleph1In N) := isOrdinal_aleph1In
  have h0 := empty_mem N
  have h1 : zfNat.{u} 1 ∈ N := trans hω (zfNat_mem_omega 1)
  have hval {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : ∃ β ∈ aleph1In N, ZFSet.pair α β ∈ g := by
    obtain ⟨β, hβ, -⟩ := hgf.2 α hα
    exact ⟨β, (ZFSet.pair_mem_prod.mp (hgf.1 hβ)).2, hβ⟩
  have huniq {α β β' : ZFSet.{u}} := (isFunction_of_isFunc hgf).2 α β β'
  have hin {α β : ZFSet.{u}} (h : ZFSet.pair α β ∈ g) := ZFSet.pair_mem_prod.mp (hgf.1 h)
  have hlt {α β : ZFSet.{u}} (h : ZFSet.pair α β ∈ g) : α ∈ β :=
    (hsteps _ (hin h).1 _ (hin h).2 h).1
  obtain ⟨C, hC, hCc, hcl⟩ := IndependentSplitting.exists_club_closed (M := N)
    (R := fun γ β ↦ ZFSet.pair γ β ∈ g) (by zfdef) fun γ hγ ↦ hval hγ
  have hCo {δ : ZFSet.{u}} (h : δ ∈ C) := hCc.1 h
  have hclosed {δ γ β : ZFSet.{u}} (hδ : δ ∈ C) (hγ : γ ∈ δ) (h : ZFSet.pair γ β ∈ g) : β ∈ δ := by
    obtain ⟨ε, hε, -, β', hβ', h'⟩ := (hcl δ hδ).2 γ hγ
    exact huniq h h' ▸ (hOo.mem (hCo hδ)).isTransitive.mem_trans hβ' hε
  let S := ZFSet.pairSep (fun δ β ↦ δ ∈ C ∧ ZFSet.pair δ β ∈ g) (aleph1In N) (aleph1In N)
  let T := ZFSet.pairSep (fun β γ ↦ (∃ δ ∈ C, ZFSet.pair δ β ∈ g) ∧ ZFSet.pair β γ ∈ g)
    (aleph1In N) (aleph1In N)
  have hS : S ∈ N := pairSep_mem (by zfdef) hO hO
  have hT' : T ∈ N := pairSep_mem (by zfdef) hO hO
  have hSi {δ β : ZFSet.{u}} : ZFSet.pair δ β ∈ S ↔ δ ∈ C ∧ ZFSet.pair δ β ∈ g :=
    Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨(hin h.2).1, (hin h.2).2, h⟩⟩
  have hTi {β γ : ZFSet.{u}} : ZFSet.pair β γ ∈ T ↔
      (∃ δ ∈ C, ZFSet.pair δ β ∈ g) ∧ ZFSet.pair β γ ∈ g :=
    Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨(hin h.2).1, (hin h.2).2, h⟩⟩
  let F := ZFSet.sep (fun B ↦ ∃ δ ∈ C, ∃ β ∈ aleph1In N, ∃ γ ∈ aleph1In N, ZFSet.pair δ β ∈ g ∧
    ZFSet.pair β γ ∈ g ∧ ∀ i ∈ ZFSet.omega, i ∈ B ↔ CodesSteps p A δ β γ i)
      (powersetIn N ZFSet.omega)
  have hF : F ∈ N := sep_mem_of_definable (by unfold CodesSteps; zfdef) (powersetIn_mem hω)
  refine ⟨S, hS, T, hT', F, hF, ⟨fun α _ β _ h ↦ hlt (hSi.mp h).2, fun α _ β _ h ↦
    hlt (hTi.mp h).2, fun α _ β _ γ _ δ _ h h' ↦ ?_⟩, fun B hB ↦ ?_, fun D hD hseq ↦ ?_⟩
  · -- the intervals are disjoint
    obtain ⟨hα, hαβ⟩ := hSi.mp h
    obtain ⟨⟨ε, hε, hεγ⟩, hγδ⟩ := hTi.mp h'
    rcases (hOo.mem (hCo hα)).mem_trichotomous (hOo.mem (hCo hε)) with h | rfl | h
    · have h1 := (hOo.mem (hin hεγ).2).isTransitive.mem_trans (hclosed hε h hαβ) (hlt hεγ)
      exact .inl (ZFSet.mem_asymm h1)
    · obtain rfl := huniq hαβ hεγ
      exact .inl (ZFSet.mem_irrefl _)
    · exact .inr (ZFSet.mem_asymm (hclosed hα (hclosed hα h hεγ) hγδ))
  · obtain ⟨-, δ, hδ, β, hβ, γ, hγ, h1, h2, h⟩ := ZFSet.mem_sep.mp hB
    exact ⟨δ, hCo hδ, β, hβ, γ, hγ, hSi.mpr ⟨hδ, h1⟩, hTi.mpr ⟨⟨δ, hδ, h1⟩, h2⟩, h⟩
  -- the set described by a member of the sequence
  let W (n : ZFSet.{u}) := ZFSet.sep (fun m ↦ ∃ i ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair m (zfNat.{u} 1)) i ∈ p ∧ ZFSet.pair n i ∈ D) ZFSet.omega
  have hW {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : W n ∈ N := by
    have := trans hω hn
    exact sep_mem_of_definable (by zfdef) hω
  obtain ⟨α₀, hα₀, hbound⟩ := exists_countable_bound (N := N) hω isCountableIn_omega
    (R := fun n ε ↦ ∀ X ∈ powersetIn N ZFSet.omega, (∀ m ∈ ZFSet.omega, m ∈ X ↔ ∃ i ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair m (zfNat.{u} 1)) i ∈ p ∧ ZFSet.pair n i ∈ D) →
        (∀ α ∈ aleph1In N, AlmostIn Y α X → α ∈ ε) ∨ ∀ α ∈ aleph1In N, AlmostOut Y α X → α ∈ ε)
    (by have := powersetIn_mem (M := N) hω; unfold AlmostIn AlmostOut; zfdef) fun n hn ↦ by
      have he {X : ZFSet.{u}} (hX : X ∈ powersetIn N ZFSet.omega) (h : ∀ m ∈ ZFSet.omega, m ∈ X ↔
          ∃ i ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair m (zfNat.{u} 1)) i ∈ p ∧
            ZFSet.pair n i ∈ D) : X = W n := ZFSet.ext fun m ↦ by
        have hX := ((mem_powersetIn hω).mp hX).2
        exact ⟨fun hm ↦ ZFSet.mem_sep.mpr ⟨hX hm, (h m (hX hm)).mp hm⟩, fun hm ↦
          (h m (ZFSet.mem_sep.mp hm).1).mpr (ZFSet.mem_sep.mp hm).2⟩
      rcases hsep _ (hW hn) with ⟨ε, hε, h⟩ | ⟨ε, hε, h⟩
      · exact ⟨ε, hε, fun X hX h' ↦ .inl (he hX h' ▸ h)⟩
      · exact ⟨ε, hε, fun X hX h' ↦ .inr (he hX h' ▸ h)⟩
  obtain ⟨δ, hδ, hαδ⟩ := hCc.2.1 α₀ hα₀
  obtain ⟨β, hβ, hδβ⟩ := hval (hCo hδ)
  obtain ⟨γ, hγ, hβγ⟩ := hval hβ
  have hαN := trans hO (hCo hδ)
  have hβN := trans hO hβ
  have hγN := trans hO hγ
  let B := ZFSet.sep (CodesSteps p A δ β γ) ZFSet.omega
  have hB : B ∈ N := sep_mem_of_definable (by unfold CodesSteps; zfdef) hω
  have hBi {i : ZFSet.{u}} : i ∈ B ↔ i ∈ ZFSet.omega ∧ CodesSteps p A δ β γ i := ZFSet.mem_sep
  refine ⟨B, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨hB, ZFSet.sep_subset⟩, δ, hδ, β, hβ, γ, hγ,
    hδβ, hβγ, fun i hi ↦ hBi.trans (and_iff_right hi)⟩, fun n hn ↦ ?_⟩
  obtain ⟨ε, hε, h⟩ := hbound n hn
  have hδo := hOo.mem (hCo hδ)
  have hεδ : ε ∈ δ := hδo.isTransitive.mem_trans hε hαδ
  have hεβ : ε ∈ β := (hOo.mem hβ).isTransitive.mem_trans hεδ (hlt hδβ)
  rcases h (W n) ((mem_powersetIn hω).mpr ⟨hW hn, ZFSet.sep_subset⟩)
    fun m hm ↦ ZFSet.mem_sep.trans (and_iff_right hm) with h | h
  · have h : ¬ AlmostIn Y δ (W n) := fun h' ↦ ZFSet.mem_asymm hεδ (h δ (hCo hδ) h')
    unfold AlmostIn at h
    push Not at h
    obtain ⟨m, hm, -, hmY, hmW⟩ := h ∅ ZFSet.omega_zero
    obtain ⟨i, hi, hmi, hni⟩ := hseq n hn m hm
    obtain ⟨-, -, c, hc, hci⟩ := Filling.pair_mem_pairSep.mp hmi
    refine ⟨i, hi, hni, hBi.mpr ⟨hi, m, hm, .inl ⟨?_, ((hsteps δ (hCo hδ) β hβ hδβ).2 m hm).mp
      hmY⟩⟩⟩
    rcases mem_zfNat_two_iff.mp hc with rfl | rfl
    · exact hci
    · exact (hmW (ZFSet.mem_sep.mpr ⟨hm, i, hi, hci, hni⟩)).elim
  · have h : ¬ AlmostOut Y β (W n) := fun h' ↦ ZFSet.mem_asymm hεβ (h β hβ h')
    unfold AlmostOut at h
    push Not at h
    obtain ⟨m, hm, -, hmY, hmW⟩ := h ∅ ZFSet.omega_zero
    obtain ⟨-, i, hi, hmi, hni⟩ := ZFSet.mem_sep.mp hmW
    exact ⟨i, hi, hni, hBi.mpr ⟨hi, m, hm, .inr ⟨hmi, ((hsteps β hβ γ hγ hβγ).2 m hm).mp hmY⟩⟩⟩

/-- **No set separates two classes which have a family.** The model may be larger than the model in
which the family was found. -/
theorem not_separatesSteps {o S T F W : ZFSet.{u}} (hpN : p ∈ N) (hp : IsCoding p)
    (hF : IsStepFamily p o A S T F)
    (h : CatchesRows N ZFSet.omega (pairRows p) F) (hW : W ∈ N) :
    ¬ SeparatesSteps o A S T W := by
  rintro ⟨hin, hout⟩
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h0 := empty_mem N
  have h1 : zfNat.{u} 1 ∈ N := trans hω (zfNat_mem_omega 1)
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  -- the finite modification of `W` given by a finite sequence
  let In (s m : ZFSet.{u}) : Prop :=
    ZFSet.pair m (zfNat.{u} 1) ∈ s ∨ (ZFSet.pair m ∅ ∉ s ∧ m ∈ W)
  let R (D s : ZFSet.{u}) : Prop := ∀ i ∈ ZFSet.omega.{u}, i ∈ D ↔ ∃ m ∈ ZFSet.omega.{u},
    (ZFSet.pair (ZFSet.pair m ∅) i ∈ p ∧ ¬ In s m) ∨
      (ZFSet.pair (ZFSet.pair m (zfNat.{u} 1)) i ∈ p ∧ In s m)
  have hR : Definable2 N R := by unfold R In; zfdef
  let 𝒟 := ZFSet.sep (fun D ↦ ∃ s ∈ rndBinSeqs.{u}, R D s) (powersetIn N ZFSet.omega)
  have h𝒟 : 𝒟 ∈ N := sep_mem_of_definable (by zfdef [hR]) (powersetIn_mem hω)
  have hsub {D : ZFSet.{u}} (hD : D ∈ 𝒟) : D ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hD).1).2
  have h𝒟c : IsCountableIn N 𝒟 := hasInjectionIn_trans h𝒟 hB hω
    (ProperPreservation.hasInjectionIn_of_determined h𝒟 hB hR
      (fun D hD ↦ (ZFSet.mem_sep.mp hD).2) fun D hD D' hD' s _ h h' ↦ ZFSet.ext fun i ↦
        ⟨fun hi ↦ (h' i (hsub hD hi)).mpr ((h i (hsub hD hi)).mp hi), fun hi ↦
          (h i (hsub hD' hi)).mpr ((h' i (hsub hD' hi)).mp hi)⟩) isCountableIn_rndBinSeqs
  obtain ⟨B, hBF, hit⟩ := CatchesRows.countable h (pairRows_mem hpN) (nonemptyRows_pairRows hp)
    h𝒟 h𝒟c
  obtain ⟨α, hα, β, hβ, γ, hγ, hS, hT, hBi⟩ := hF B hBF
  obtain ⟨k, hk, hk'⟩ := hin α hα β hβ hS
  obtain ⟨l, hl, hl'⟩ := hout β hβ γ hγ hT
  obtain ⟨b, hb, hbn⟩ := exists_common_bound hk hl
  -- modify `W` below a common bound
  let x := ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega.{u}, (z = ZFSet.pair m (zfNat.{u} 1) ∧
    ZFSet.pair β m ∈ A ∧ ZFSet.pair α m ∉ A) ∨ (z = ZFSet.pair m ∅ ∧
      ¬ (ZFSet.pair β m ∈ A ∧ ZFSet.pair α m ∉ A))) (ZFSet.prod ZFSet.omega (zfNat.{u} 2))
  have hx {m c : ZFSet.{u}} : ZFSet.pair m c ∈ x ↔ m ∈ ZFSet.omega ∧
      ((c = zfNat.{u} 1 ∧ ZFSet.pair β m ∈ A ∧ ZFSet.pair α m ∉ A) ∨
        (c = ∅ ∧ ¬ (ZFSet.pair β m ∈ A ∧ ZFSet.pair α m ∉ A))) := by
    constructor
    · intro h
      obtain ⟨-, m', hm, ⟨he, h'⟩ | ⟨he, h'⟩⟩ := ZFSet.mem_sep.mp h <;>
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exacts [⟨hm, .inl ⟨rfl, h'⟩⟩, ⟨hm, .inr ⟨rfl, h'⟩⟩]
    · rintro ⟨hm, ⟨rfl, h⟩ | ⟨rfl, h⟩⟩
      · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, one_mem_zfNat_two⟩, m, hm,
          .inl ⟨rfl, h⟩⟩
      · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, empty_mem_zfNat_two⟩, m, hm,
          .inr ⟨rfl, h⟩⟩
  have hxf : ZFSet.IsFunc ZFSet.omega (zfNat.{u} 2) x := by
    refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
    by_cases h : ZFSet.pair β m ∈ A ∧ ZFSet.pair α m ∉ A
    · exact ⟨_, hx.mpr ⟨hm, .inl ⟨rfl, h⟩⟩, fun c hc ↦ by
        rcases (hx.mp hc).2 with h' | h'
        exacts [h'.1, (h'.2 h).elim]⟩
    · exact ⟨_, hx.mpr ⟨hm, .inr ⟨rfl, h⟩⟩, fun c hc ↦ by
        rcases (hx.mp hc).2 with h' | h'
        exacts [(h h'.2).elim, h'.1]⟩
  have hb1 := ZFSet.omega_succ hb
  obtain ⟨j, hj⟩ := mem_omega_iff.mp hb1
  let s := restrict x (insert b b)
  have hs : s ∈ rndBinSeqs.{u} := by
    change restrict x (insert b b) ∈ _
    rw [hj]
    exact restrict_mem_rndBinSeqs_of_cantor hxf j
  have hsN := trans hB hs
  have hlow {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hmb : m ∈ insert b b) :
      In s m ↔ ZFSet.pair β m ∈ A ∧ ZFSet.pair α m ∉ A := by
    constructor
    · rintro (h | ⟨h, -⟩)
      · rcases (hx.mp (pair_mem_restrict.mp h).1).2 with h' | h'
        exacts [h'.2, (empty_ne_zfNat_one h'.1.symm).elim]
      · by_contra h'
        exact h (pair_mem_restrict.mpr ⟨hx.mpr ⟨hm, .inr ⟨rfl, h'⟩⟩, hmb⟩)
    · exact fun h ↦ .inl (pair_mem_restrict.mpr ⟨hx.mpr ⟨hm, .inl ⟨rfl, h⟩⟩, hmb⟩)
  have hhigh {m : ZFSet.{u}} (hmb : m ∉ insert b b) : In s m ↔ m ∈ W := by
    refine ⟨fun h ↦ ?_, fun h ↦ .inr ⟨fun h' ↦ hmb (pair_mem_restrict.mp h').2, h⟩⟩
    rcases h with h | h
    exacts [(hmb (pair_mem_restrict.mp h).2).elim, h.2]
  have hlate {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hmb : m ∉ insert b b) : k ∈ m ∧ l ∈ m := by
    refine hbn m hm ?_
    rcases (isOrdinal_omega.mem hb).mem_trichotomous (isOrdinal_omega.mem hm) with h | rfl | h
    exacts [h, (hmb (ZFSet.mem_insert _ _)).elim, (hmb (ZFSet.mem_insert_of_mem _ h)).elim]
  let D := ZFSet.sep (fun i ↦ ∃ m ∈ ZFSet.omega.{u},
    (ZFSet.pair (ZFSet.pair m ∅) i ∈ p ∧ ¬ In s m) ∨
      (ZFSet.pair (ZFSet.pair m (zfNat.{u} 1)) i ∈ p ∧ In s m)) ZFSet.omega
  have hD : D ∈ N := sep_mem_of_definable (by unfold In; zfdef) hω
  have hD𝒟 : D ∈ 𝒟 := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨hD, ZFSet.sep_subset⟩, s, hs,
    fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
  obtain ⟨i, hiD, hiB⟩ := hit D hD𝒟 ⟨ZFSet.sep_subset, fun m hm ↦ by
    by_cases h : In s m
    · obtain ⟨i, hi, hmi⟩ := hp.exists_code hm one_mem_zfNat_two
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, m, hm, .inr ⟨hmi, h⟩⟩,
        Filling.pair_mem_pairSep.mpr ⟨hm, hi, _, one_mem_zfNat_two, hmi⟩⟩
    · obtain ⟨i, hi, hmi⟩ := hp.exists_code hm empty_mem_zfNat_two
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, m, hm, .inl ⟨hmi, h⟩⟩,
        Filling.pair_mem_pairSep.mpr ⟨hm, hi, _, empty_mem_zfNat_two, hmi⟩⟩⟩
  obtain ⟨hi, m, hm, hmi⟩ := ZFSet.mem_sep.mp hiD
  obtain ⟨m', -, hmi'⟩ := (hBi i hi).mp hiB
  rcases hmi with ⟨hmi, h⟩ | ⟨hmi, h⟩ <;> rcases hmi' with ⟨hmi', h'⟩ | ⟨hmi', h'⟩ <;>
    obtain ⟨rfl, he⟩ := hp.inj hmi hmi'
  · by_cases hmb : m ∈ insert b b
    · exact h ((hlow hm hmb).mpr h')
    · exact h ((hhigh hmb).mpr (hk' m hm (hlate hm hmb).1 h'))
  · exact empty_ne_zfNat_one he
  · exact empty_ne_zfNat_one he.symm
  · by_cases hmb : m ∈ insert b b
    · exact h'.2 ((hlow hm hmb).mp h).1
    · exact hl' m hm (hlate hm hmb).2 h' ((hhigh hmb).mp h)

end TopologyByExample.Forcing.FarQSetRows
