/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Amalgam
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TowerAutomorphisms.Dense

/-!
# Uncountable sets of normal conditions

Among uncountably many normal conditions with last coordinate `η` two are compatible, in the sense
that a condition of the stage `η` below both restrictions forces their last coordinates to be
compatible. By the pigeonhole principle we may assume that all last stems are equal, and by the
`Δ`-system lemma that the supports form a `Δ`-system. If `μ` is the largest coordinate of the root
below `η`, then the countable chain condition of the iteration of length `μ + 1` gives two
conditions with compatible restrictions, and these can be amalgamated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel CccPrecaliber

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {A η : ZFSet.{u}}

/-- Uncountably many of the conditions have the same last stem. -/
private theorem exists_stem_piece (ok : D.Ok N.carrier) (hη : η ∈ aleph2In N.carrier)
    (hA : A ∈ N.carrier) (hAd : A ⊆ fsDomain N.carrier (insert η η))
    (hAu : ¬ IsCountableIn N.carrier A) (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ k L, NormalAt D k L q)
    (B : Book N) :
    ∃ A' ∈ N.carrier, A' ⊆ A ∧ ¬ IsCountableIn N.carrier A' ∧ ∀ q ∈ A', ∀ q' ∈ A',
      D.st η (apply q η) = D.st η (apply q' η) := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hO : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hηM := trans aleph2In_mem hη
  have hS := ok.S_mem
  have hωω := prod_mem hω hω
  let R (s q : ZFSet.{u}) : Prop := ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ZFSet.pair i j ∈ s ↔ ∃ a ∈ aleph1In N.carrier, ZFSet.pair η a ∈ q ∧
      ZFSet.pair η (ZFSet.pair a (ZFSet.pair i j)) ∈ D.S
  have hR : Definable2 N.carrier R := by zfdef
  have hval {q : ZFSet.{u}} (hq : q ∈ A) {s : ZFSet.{u}} (h : R s q) (i j : ℕ) :
      D.st η (apply q η) i j ↔ ZFSet.pair (zfNat i) (zfNat j) ∈ s := by
    obtain ⟨hf, -, -, ha⟩ := cond_spec (B.index_succ hη) (hAd hq)
    rw [h _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)]
    have h1 := ha η (hAn q hq).1
    refine ⟨fun h ↦ ⟨_, h1.1, h1.2, h⟩, fun ⟨a, _, h2, h3⟩ ↦ ?_⟩
    rw [Code.st, apply_eq_of_mem hf h2]
    exact h3
  by_contra! hno
  refine hAu (isCountableIn_of_cover (nsvFinSubsetsIn_mem hωω) hA (isCountableIn_nsvFinSubsetsIn hωω
    (isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega)) hR (fun s hs ↦ ?_)
      fun q hq ↦ ?_)
  · by_contra hu
    obtain ⟨q, hq, q', hq', h⟩ := hno _ (sep_mem₂ hR hA (trans (nsvFinSubsetsIn_mem hωω) hs))
      ZFSet.sep_subset hu
    obtain ⟨hq, h1⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨hq', h2⟩ := ZFSet.mem_sep.mp hq'
    refine h (funext fun i ↦ funext fun j ↦ propext ?_)
    exact (hval hq h1 i j).trans (hval hq' h2 i j).symm
  · obtain ⟨hf, -, -, ha⟩ := cond_spec (B.index_succ hη) (hAd hq)
    obtain ⟨hηq, k, L, hn⟩ := hAn q hq
    obtain ⟨ha1, ha2⟩ := ha η hηq
    have haM := trans hO ha1
    have hP : Definable1 N.carrier fun z ↦ ZFSet.pair η (ZFSet.pair (apply q η) z) ∈ D.S := by
      zfdef
    have hsM := sep_mem_of_definable hP hωω
    refine ⟨_, (mem_nsvFinSubsetsIn hωω).mpr ⟨hsM, ZFSet.sep_subset,
      CohenSymmetry.finite_in hsM ?_⟩, fun i hi j hj ↦ ?_⟩
    · refine ((hn.stem η hηq).finite.image fun x ↦ ZFSet.pair (zfNat x.1) (zfNat x.2)).subset ?_
      intro z hz
      obtain ⟨hz, hs⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨(i, j), hs, rfl⟩
    · rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_right ⟨hi, hj⟩]
      exact ⟨fun h ↦ ⟨_, ha1, ha2, h⟩, fun ⟨a, _, h2, h3⟩ ↦ apply_eq_of_mem hf h2 ▸ h3⟩

/-- Uncountably many conditions have supports which form a `Δ`-system. -/
private theorem exists_delta {α : ZFSet.{u}} (hα : B.Index α) (hA : A ∈ N.carrier)
    (hAd : A ⊆ fsDomain N.carrier α) (hAu : ¬ IsCountableIn N.carrier A) :
    ∃ A' ∈ N.carrier, A' ⊆ A ∧ ¬ IsCountableIn N.carrier A' ∧ ∃ ρ : ZFSet.{u},
      ∀ q ∈ A', ∀ q' ∈ A', q ≠ q' → dom q ∩ dom q' = ρ := by
  have hαM := B.index_mem hα
  obtain ⟨F, hF, hFf, hFd⟩ := exists_selector_of_definable hA (nsvFinSubsetsIn_mem hαM)
    (P := fun q d ↦ d = dom q) (by zfdef) fun q hq ↦ by
      obtain ⟨hqM, -, -, hfin⟩ := (mem_fsDomain hαM).mp (hAd hq)
      exact ⟨_, (mem_nsvFinSubsetsIn hαM).mpr
        ⟨dom_mem hqM, (cond_spec hα (hAd hq)).2.2.1, hfin⟩, rfl⟩
  obtain ⟨A', hA', hs, hu, ρ, -, -, -, h⟩ := exists_uncountable_delta_subset hA hαM hF hAu hFf
  refine ⟨A', hA', hs, hu, ρ, fun q hq q' hq' hne ↦ ?_⟩
  rw [← hFd q (hs hq), ← hFd q' (hs hq')]
  exact h q hq q' hq' hne

/-- Two of uncountably many conditions have compatible restrictions. -/
private theorem exists_compat {α β : ZFSet.{u}} (hα : B.Index α) (hβ : B.Index β) (hβα : β ⊆ α)
    (hA : A ∈ N.carrier) (hAd : A ⊆ fsDomain N.carrier α) (hAu : ¬ IsCountableIn N.carrier A) :
    ∃ q ∈ A, ∃ q' ∈ A, q ≠ q' ∧ (B.poset hβ).Compat (restrict q β) (restrict q' β) := by
  have hβM := B.index_mem hβ
  by_contra! hno
  have hP : Definable1 N.carrier fun x ↦ ∃ q ∈ A, x = restrict q β := by zfdef
  have hE := sep_mem_of_definable hP (fsDomain_mem (M := N.carrier) hβM)
  refine hAu (isCountableIn_of_injective (R := fun x q ↦ x = restrict q β) hA hE
    (fsIter_hasCCC N B.mem B.func β hβ _ hE ⟨ZFSet.sep_subset, ?_⟩) (by zfdef) (fun q hq ↦ ?_) ?_)
  · intro x hx x' hx' hne
    obtain ⟨-, q, hq, rfl⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, q', hq', rfl⟩ := ZFSet.mem_sep.mp hx'
    exact hno q hq q' hq' fun h ↦ hne (h ▸ rfl)
  · exact ⟨_, ZFSet.mem_sep.mpr
      ⟨Book.restrict_mem_domain hα hβ hβα (hAd hq), q, hq, rfl⟩, rfl⟩
  · rintro _ - q hq q' hq' rfl h
    by_contra hne
    have hd := Book.restrict_mem_domain hα hβ hβα (hAd hq)
    exact hno q hq q' hq' hne (h ▸ ⟨_, hd, (B.poset hβ).le_refl _ hd, (B.poset hβ).le_refl _ hd⟩)

/-- Among uncountably many normal conditions with last coordinate `η` there are two with
compatible restrictions to `η` and, below a condition of the stage `η`, compatible last
coordinates. -/
theorem exists_pair (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier)
    (hg : ∀ γ ∈ η, B.Good γ) (hA : A ∈ N.carrier) (hAd : A ⊆ fsDomain N.carrier (insert η η))
    (hAu : ¬ IsCountableIn N.carrier A) (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ k L, NormalAt D k L q) :
    ∃ p ∈ A, ∃ p' ∈ A, p ≠ p' ∧ ∃ t ∈ fsDomain N.carrier η,
      (B.poset (B.index_lt hη)).Le t (restrict p η) ∧
      (B.poset (B.index_lt hη)).Le t (restrict p' η) ∧ ∃ c ∈ aleph1In N.carrier,
        ∀ K, IsGeneric (B.poset (B.index_lt hη)) K → t ∈ K →
          Rel D K η c (apply p η) ∧ Rel D K η c (apply p' η) := by
  have hα := B.index_succ hη
  have hi := B.index_lt hη
  have ho := B.index_ordinal hi
  obtain ⟨A₁, hA₁, hs₁, hu₁, hst⟩ := exists_stem_piece ok hη hA hAd hAu hAn B
  obtain ⟨A₂, hA₂, hs₂, hu₂, ρ, hρ⟩ := exists_delta hα hA₁ (fun _ h ↦ hAd (hs₁ h)) hu₁
  have hA₂A {q : ZFSet.{u}} (h : q ∈ A₂) : q ∈ A := hs₁ (hs₂ h)
  have hd {q : ZFSet.{u}} (h : q ∈ A₂) := hAd (hA₂A h)
  -- the stage `β` contains the root below `η`, and is `0` or the successor of a member of the root
  obtain ⟨β, hβ, hβη, hρβ, hβ0⟩ : ∃ β, B.Index β ∧ β ⊆ η ∧ (∀ γ ∈ ρ, γ ∈ η → γ ∈ β) ∧
      (β = ∅ ∨ ∃ μ ∈ ρ, β = insert μ μ) := by
    obtain ⟨q, hq, q', hq', hne⟩ := exists_ne_of_uncountable hA₂ hu₂
    have hr := hρ q hq q' hq' hne
    have hfin : {γ | γ ∈ ρ ∧ γ ∈ η}.Finite :=
      (cond_spec hα (hd hq)).2.1.subset fun γ h ↦ (ZFSet.mem_inter.mp (hr ▸ h.1)).1
    by_cases h0 : {γ | γ ∈ ρ ∧ γ ∈ η}.Nonempty
    · obtain ⟨μ, ⟨hμ, hμη⟩, hmax⟩ := exists_max hfin h0 fun _ h ↦ ho.mem h.2
      refine ⟨insert μ μ, B.index_succ (B.index_subset hi hμη), fun x hx ↦ ?_,
        fun γ hγ hγη ↦ ZFSet.mem_insert_iff.mpr (hmax γ ⟨hγ, hγη⟩).symm, .inr ⟨μ, hμ, rfl⟩⟩
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [hμη, ho.isTransitive _ hμη hx]
    · exact ⟨∅, B.index_lt (omega_subset_alephNatIn 2 (zfNat_mem_omega 0)),
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun γ h h' ↦ (h0 ⟨γ, h, h'⟩).elim, .inl rfl⟩
  have hβα : β ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβη h)
  have hgβ : ∀ γ ∈ β, B.Good γ := fun γ h ↦ hg γ (hβη h)
  obtain ⟨p, hp, p', hp', hne, z₀, hz₀, hzp, hzp'⟩ :=
    exists_compat hα hβ hβα hA₂ (fun _ h ↦ hd h) hu₂
  obtain ⟨hηp, k, L, hnp⟩ := hAn p (hA₂A hp)
  obtain ⟨hηp', k', L', hnp'⟩ := hAn p' (hA₂A hp')
  have hstem := hst p (hs₂ hp) p' (hs₂ hp')
  obtain rfl : k = k' := (hnp.stem η hηp).unique (hstem ▸ hnp'.stem η hηp')
  obtain ⟨z, hz, hzz, -, n, hn, Lz, hnz⟩ := exists_normal_le ok ht hβ hgβ k hz₀
  have h1 := (B.poset hβ).le_trans hzz hzp
  have h2 := (B.poset hβ).le_trans hzz hzp'
  have hr := hρ p hp p' hp' hne
  refine ⟨p, hA₂A hp, p', hA₂A hp', hne, ?_⟩
  have key := fun G ↦ amalgam (G := G) ok ht hη hg hβ hβη hz hnz (hd hp) (hd hp') hnp hnp' hηp
    hηp' hstem (fun γ h h' ↦ ((ZFSet.mem_insert_iff.mp ((cond_spec hα (hd hp)).2.2.1 h)).imp id
      fun hγ ↦ hρβ γ (hr ▸ ZFSet.mem_inter.mpr ⟨h, h'⟩) hγ).symm) h1 h2
  rcases hβ0 with rfl | ⟨μ, hμ, rfl⟩
  · exact key _ (isStem_id n) (cut_id hn) fun ζ ν _ h ↦ (ZFSet.notMem_empty _ h).elim
  have hμβ : μ ∈ insert μ μ := ZFSet.mem_insert _ _
  obtain ⟨hμp, hμp'⟩ := ZFSet.mem_inter.mp (hr.symm ▸ hμ : μ ∈ dom p ∩ dom p')
  have hμz : μ ∈ dom z := dom_of_le hβ h1 (mem_dom_restrict.mpr ⟨hμp, hμβ⟩)
  refine key (D.st μ (apply z μ)) (hnz.stem μ hμz) ?_ fun ζ ν hx hζ K hK hzK ↦ ?_
  · exact (hnp.stem μ hμp).cut.mono (stem_sub ok ht hβ hgβ hα hβα hz (hd hp) hnp h1 hμp hμβ)
  · rcases ZFSet.mem_insert_iff.mp hζ with rfl | hζ
    · exact follows_of_sub (inj_tow ok ht hβ hgβ hK hμβ) (hnz.sub_tow hzK hμz)
    · rcases hx with hx | hx
      · exact (ext_of_le ok ht hβ hgβ hα hβα (hd hp) hnp h1 hμp hμβ hK hzK).2 ζ ν hx hζ
      · exact (ext_of_le ok ht hβ hgβ hα hβα (hd hp') hnp' h2 hμp' hμβ hK hzK).2 ζ ν hx hζ

end TopologyByExample.Forcing.Tower
