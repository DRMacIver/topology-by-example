/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Amalgam
import TopologyByExample.Forcing.FilledTowers.Dense
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TowerAutomorphisms.Pairs

/-!
# Uncountable sets of normal conditions

Among uncountably many normal conditions with last coordinate `η` two are compatible, in the sense
that a condition of the stage `η` below both restrictions forces their last coordinates to be
compatible. By the pigeonhole principle we may assume that all last stems are equal, and by the
`Δ`-system lemma that the supports form a `Δ`-system. The root contains the last tower stage before
each of its nonzero free members. If the root has a largest tower stage `μ` below `η`, take the
next tower stage for `β`. Otherwise only a free zero coordinate can lie in the root below `η`.
Take `β = 1` if it does and `β = 0` otherwise. The root below `η` lies below `β`, so the countable
chain condition of the iteration of length `β` gives two conditions with compatible restrictions.
The stem at `μ` keeps the promises of levels before `β`. If there is no such `μ`, there are no
such promises. In either case the two conditions can be amalgamated.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CccPrecaliber Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {A η : ZFSet.{u}}

/-- The last stem of a normal condition is coded by a member of a countable set. -/
theorem exists_stem_code (ok : D.Ok N.carrier) (B : Book N) (hη : η ∈ aleph2In N.carrier)
    (hηT : η ∈ D.T) : ∃ R : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N.carrier R ∧
      ∃ C ∈ N.carrier, IsCountableIn N.carrier C ∧
        (∀ q ∈ fsDomain N.carrier (insert η η), η ∈ dom q → (∃ k L, NormalAt D k L q) →
          ∃ s ∈ C, R s q) ∧
        ∀ s, ∀ q ∈ fsDomain N.carrier (insert η η), ∀ q' ∈ fsDomain N.carrier (insert η η),
          η ∈ dom q → η ∈ dom q' → R s q → R s q' →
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
  have hval {q : ZFSet.{u}} (hq : q ∈ fsDomain N.carrier (insert η η)) (hηq : η ∈ dom q)
      {s : ZFSet.{u}} (h : R s q) (i j : ℕ) :
      D.st η (apply q η) i j ↔ ZFSet.pair (zfNat i) (zfNat j) ∈ s := by
    obtain ⟨hf, -, -, ha⟩ := cond_spec (B.index_succ hη) hq
    rw [h _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)]
    have h1 := ha η hηq
    refine ⟨fun h ↦ ⟨_, h1.1, h1.2, h⟩, fun ⟨a, _, h2, h3⟩ ↦ ?_⟩
    rw [Code.st, apply_eq_of_mem hf h2]
    exact h3
  refine ⟨R, hR, _, finSubsetsIn_mem hωω, isCountableIn_finSubsetsIn hωω
    (isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega),
    fun q hq hηq ⟨k, L, hn⟩ ↦ ?_,
      fun s q hq q' hq' hηq hηq' h h' ↦ funext fun i ↦ funext fun j ↦ propext
        ((hval hq hηq h i j).trans (hval hq' hηq' h' i j).symm)⟩
  obtain ⟨hf, -, -, ha⟩ := cond_spec (B.index_succ hη) hq
  obtain ⟨ha1, ha2⟩ := ha η hηq
  have haM := trans hO ha1
  have hP : Definable1 N.carrier fun z ↦ ZFSet.pair η (ZFSet.pair (apply q η) z) ∈ D.S := by
    zfdef
  have hsM := sep_mem_of_definable hP hωω
  refine ⟨_, (mem_finSubsetsIn hωω).mpr ⟨hsM, ZFSet.sep_subset,
    isFiniteIn_of_finite hsM ?_⟩, fun i hi j hj ↦ ?_⟩
  · refine ((hn.stem η hηq hηT).finite.image fun x ↦ ZFSet.pair (zfNat x.1) (zfNat x.2)).subset ?_
    intro z hz
    obtain ⟨hz, hs⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨(i, j), hs, rfl⟩
  · rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_right ⟨hi, hj⟩]
    exact ⟨fun h ↦ ⟨_, ha1, ha2, h⟩, fun ⟨a, _, h2, h3⟩ ↦ apply_eq_of_mem hf h2 ▸ h3⟩

/-- Uncountably many of the conditions have the same last stem. -/
theorem exists_stem_piece (ok : D.Ok N.carrier) (hη : η ∈ aleph2In N.carrier)
    (hηT : η ∈ D.T)
    (hA : A ∈ N.carrier) (hAd : A ⊆ fsDomain N.carrier (insert η η))
    (hAu : ¬ IsCountableIn N.carrier A) (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ k L, NormalAt D k L q)
    (B : Book N) :
    ∃ A' ∈ N.carrier, A' ⊆ A ∧ ¬ IsCountableIn N.carrier A' ∧ ∀ q ∈ A', ∀ q' ∈ A',
      D.st η (apply q η) = D.st η (apply q' η) := by
  obtain ⟨R, hR, C, hC, hCc, h1, h2⟩ := exists_stem_code ok B hη hηT
  by_contra! hno
  refine hAu (isCountableIn_of_cover hC hA hCc hR (fun s hs ↦ ?_)
    fun q hq ↦ h1 q (hAd hq) (hAn q hq).1 (hAn q hq).2)
  by_contra hu
  obtain ⟨q, hq, q', hq', h⟩ := hno _ (sep_mem₂ hR hA (trans hC hs)) ZFSet.sep_subset hu
  obtain ⟨hq, h3⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨hq', h4⟩ := ZFSet.mem_sep.mp hq'
  exact h (h2 s q (hAd hq) q' (hAd hq') (hAn q hq).1 (hAn q' hq').1 h3 h4)

/-- The stage `β` is at most `η` and contains all members of `ρ` below `η`. Either there is no
earlier tower stage, or `β` belongs to `D.T` and the preceding tower stage belongs to `ρ`. -/
structure IsRootStage (D : Code.{u}) (B : Book N) (η ρ β : ZFSet.{u}) : Prop where
  index : B.Index β
  subset : β ⊆ η
  mem : ∀ γ ∈ ρ, γ ∈ η → γ ∈ β
  last : (∀ ζ ∈ β, ζ ∉ D.T) ∨ β ∈ D.T ∧ ∃ μ ∈ ρ, D.Prev β μ

/-- Promises of levels before the root stage use names of this stage. -/
theorem IsRootStage.closed {ρ β : ZFSet.{u}} (h : IsRootStage D B η ρ β) (ok : D.Ok N.carrier) :
    D.Closed N.carrier β := by
  rcases h.last with h | h
  · exact fun L hL ζ hζ ν hx ↦ (h _ hζ (ok.level L hL ζ ν hx)).elim
  · exact ok.closed β h.1

/-- For the common part `ρ` of the supports of two normal conditions there is such a stage. -/
theorem exists_isRootStage (hη : η ∈ aleph2In N.carrier) (hηT : η ∈ D.T) {q q' ρ : ZFSet.{u}}
    (hq : q ∈ fsDomain N.carrier (insert η η)) (hn : ∃ k L, NormalAt D k L q)
    (hn' : ∃ k L, NormalAt D k L q') (hr : dom q ∩ dom q' = ρ) :
    ∃ β, IsRootStage D B η ρ β := by
  have hα := B.index_succ hη
  have hi := B.index_lt hη
  have ho := B.index_ordinal hi
  -- The common part contains the last tower stage before each nonzero free member.
  have hprev {δ : ZFSet.{u}} (hδ : δ ∈ ρ) (hδT : δ ∉ D.T) (h0 : δ ≠ ∅) :
      ∃ θ ∈ ρ, D.Prev δ θ := by
    obtain ⟨hμq, hμq'⟩ := ZFSet.mem_inter.mp (hr.symm ▸ hδ : δ ∈ dom q ∩ dom q')
    obtain ⟨k, L, hn⟩ := hn
    obtain ⟨k', L', hn'⟩ := hn'
    obtain ⟨θ, hθ, h⟩ := hn.prev δ hμq hδT h0
    obtain ⟨θ', hθ', h'⟩ := hn'.prev δ hμq' hδT h0
    obtain rfl := h.unique h'
    exact ⟨θ, hr ▸ ZFSet.mem_inter.mpr ⟨hθ, hθ'⟩, h⟩
  have hfin : {γ | γ ∈ ρ ∧ γ ∈ η ∧ γ ∈ D.T}.Finite :=
    (cond_spec hα hq).2.1.subset fun γ h ↦ (ZFSet.mem_inter.mp (hr ▸ h.1)).1
  by_cases h0 : {γ | γ ∈ ρ ∧ γ ∈ η ∧ γ ∈ D.T}.Nonempty
  · obtain ⟨μ, ⟨hμ, hμη, hμT⟩, hmax⟩ := exists_max hfin h0 fun _ h ↦ ho.mem h.2.1
    obtain ⟨β, hβT, hβ, hβi, hβη⟩ := D.exists_next hμT hηT ho hμη
    have hβi := B.index_of_mem hα hβi
    refine ⟨β, hβi, hβη, fun γ hγ hγη ↦ ?_, .inr ⟨hβT, μ, hμ, hβ⟩⟩
    have hle {ξ : ZFSet.{u}} (h : ξ ∈ μ ∨ ξ = μ) : ξ ∈ β :=
      h.elim (fun h ↦ (B.index_ordinal hβi).isTransitive _ hβ.2.1 h) fun h ↦ h ▸ hβ.2.1
    by_cases hγT : γ ∈ D.T
    · exact hle (hmax γ ⟨hγ, hγη, hγT⟩)
    by_cases hz : γ = ∅
    · exact hz.symm ▸ empty_mem_of_isOrdinal (B.index_ordinal hβi)
        (fun he ↦ ZFSet.notMem_empty _ (he ▸ hβ.2.1))
    obtain ⟨θ, hθ, h1, h2, h3⟩ := hprev hγ hγT hz
    have hθμ := hmax θ ⟨hθ, ho.isTransitive _ hγη h2, h1⟩
    rcases (ho.mem hγη).mem_trichotomous (B.index_ordinal hβi) with h | rfl | h
    · exact h
    · exact (hγT hβT).elim
    · have h4 := h3 β hβT h
      have h5 := hle hθμ
      exact (h4.elim (ZFSet.mem_asymm h5) fun h ↦ ZFSet.mem_irrefl _ (h ▸ h5)).elim
  · -- The only possible common coordinate below `η` is a free coordinate zero.
    have hz (γ : ZFSet.{u}) (h : γ ∈ ρ) (h' : γ ∈ η) : γ = ∅ := by
      by_contra hn
      obtain ⟨θ, hθ, h1, h2, -⟩ := hprev h (fun hT ↦ h0 ⟨γ, h, h', hT⟩) hn
      exact h0 ⟨θ, hθ, ho.isTransitive _ h' h2, h1⟩
    have hi0 : ∅ ∈ aleph2In N.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
    by_cases h : ∅ ∈ ρ ∧ ∅ ∈ η
    · refine ⟨insert ∅ ∅, B.index_succ hi0, fun γ hγ ↦ ?_, fun γ hγ hγη ↦ ?_,
        .inl fun γ hγ hT ↦ ?_⟩
      · obtain rfl : γ = ∅ := by simpa using hγ
        exact h.2
      · rw [hz γ hγ hγη]
        exact ZFSet.mem_insert _ _
      · obtain rfl : γ = ∅ := by simpa using hγ
        exact h0 ⟨∅, h.1, h.2, hT⟩
    · refine ⟨∅, B.index_lt hi0, ZFSet.empty_subset _, fun γ hγ hγη ↦ ?_,
        .inl fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
      obtain rfl := hz γ hγ hγη
      exact (h ⟨hγ, hγη⟩).elim

/-- Finitely many normal conditions with the same height, the same last stem and the common part
`ρ` of any two supports have a common stronger condition if their restrictions to the stage `β`
have one. -/
theorem exists_below (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier)
    (hηT : η ∈ D.T) (hg : ∀ γ ∈ η, γ ∈ D.T → B.Good γ) {ρ β z₀ : ZFSet.{u}}
    (hβ : IsRootStage D B η ρ β) (hz₀ : z₀ ∈ fsDomain N.carrier β) {s : ℕ → ℕ → Prop} {k m : ℕ}
    (hm : 0 < m) {p L : ℕ → ZFSet.{u}}
    (hp : ∀ v < m, p v ∈ fsDomain N.carrier (insert η η)) (hnp : ∀ v < m, NormalAt D k (L v) (p v))
    (hηp : ∀ v < m, η ∈ dom (p v)) (hst : ∀ v < m, D.st η (apply (p v) η) = s)
    (hρ : ∀ v < m, ρ ⊆ dom (p v))
    (hr : ∀ v < m, ∀ v' < m, v ≠ v' → dom (p v) ∩ dom (p v') = ρ)
    (hzp : ∀ v < m, (B.poset hβ.index).Le z₀ (restrict (p v) β)) :
    ∃ t ∈ fsDomain N.carrier (insert η η), ∀ v < m, Below D B t (p v) := by
  have hα := B.index_succ hη
  have hβα : β ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβ.subset h)
  have hgβ : ∀ γ ∈ β, γ ∈ D.T → B.Good γ := fun γ h ↦ hg γ (hβ.subset h)
  obtain ⟨z, hz, hzz, -, n, hn, Lz, hnz⟩ := exists_normal_le ok ht hβ.index hgβ k hz₀
  have h1 (v : ℕ) (hv : v < m) := (B.poset hβ.index).le_trans hzz (hzp v hv)
  have key := fun G hG hc h ↦ amalgam (G := G) ok ht hη hηT hg hβ.index hβ.subset
    (hβ.closed ok) hz hnz hG hc
    (hst 0 hm ▸ (hnp 0 hm).stem η (hηp 0 hm) hηT) m hp hnp hηp hst
    (fun v hv v' hv' hne γ h h' ↦ ((ZFSet.mem_insert_iff.mp ((cond_spec hα (hp v hv)).2.2.1 h)).imp
      id fun hγ ↦ hβ.mem γ (hr v hv v' hv' hne ▸ ZFSet.mem_inter.mpr ⟨h, h'⟩) hγ).symm) h1 h
  suffices h : ∃ G, IsStem n G ∧ Cut G k ∧ ∀ v < m, ∀ ζ ν, ZFSet.pair ζ ν ∈ L v → ζ ∈ β →
      ∀ K, IsGeneric (B.poset hβ.index) K → z ∈ K → Follows k G (tow D K ζ) (ev K ν) by
    obtain ⟨G, hG, hc, h⟩ := h
    obtain ⟨t, ht, -, -, -, -, -, h⟩ := key G hG hc h
    exact ⟨t, ht, h⟩
  rcases hβ.last with h0 | ⟨-, μ, hμ, hμT, hμβ, hμmax⟩
  · exact ⟨_, isStem_id n, cut_id hn, fun v hv ζ ν hx h ↦
      (h0 ζ h (ok.level _ (hnp v hv).mem ζ ν hx)).elim⟩
  have hμz : μ ∈ dom z := dom_of_le hβ.index (h1 0 hm)
    (mem_dom_restrict.mpr ⟨hρ 0 hm hμ, hμβ⟩)
  refine ⟨D.st μ (apply z μ), hnz.stem μ hμz hμT, ((hnp 0 hm).stem μ (hρ 0 hm hμ) hμT).cut.mono
    (stem_sub ok ht hβ.index hgβ hα hβα hz (hp 0 hm) (hnp 0 hm) (h1 0 hm) (hρ 0 hm hμ) hμβ hμT),
    fun v hv ζ ν hx hζ K hK hzK ↦ ?_⟩
  rcases (hμmax ζ (ok.level (L v) (hnp v hv).mem ζ ν hx) hζ).symm with rfl | hζ
  · exact follows_of_sub (inj_tow ok ht hβ.index hgβ hK hμβ hμT) (hnz.sub_tow hzK hμz)
  · exact (ext_of_le ok ht hβ.index hgβ hα hβα (hp v hv) (hnp v hv) (h1 v hv) (hρ v hv hμ) hμβ hμT
      hK hzK).2 ζ ν hx hζ

/-- Among uncountably many normal conditions with last coordinate `η` from `D.T` there are two with
compatible restrictions to `η` and, below a condition of the stage `η`, compatible last
coordinates. -/
theorem exists_pair (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier)
    (hηT : η ∈ D.T) (hg : ∀ γ ∈ η, γ ∈ D.T → B.Good γ) (hA : A ∈ N.carrier)
    (hAd : A ⊆ fsDomain N.carrier (insert η η))
    (hAu : ¬ IsCountableIn N.carrier A) (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ k L, NormalAt D k L q) :
    ∃ p ∈ A, ∃ p' ∈ A, p ≠ p' ∧ ∃ t ∈ fsDomain N.carrier η,
      (B.poset (B.index_lt hη)).Le t (restrict p η) ∧
      (B.poset (B.index_lt hη)).Le t (restrict p' η) ∧ ∃ c ∈ aleph1In N.carrier,
        ∀ K, IsGeneric (B.poset (B.index_lt hη)) K → t ∈ K →
          Rel D K η c (apply p η) ∧ Rel D K η c (apply p' η) := by
  have hα := B.index_succ hη
  have hi := B.index_lt hη
  obtain ⟨A₁, hA₁, hs₁, hu₁, hst⟩ := exists_stem_piece ok hη hηT hA hAd hAu hAn B
  obtain ⟨A₂, hA₂, hs₂, hu₂, ρ, hρ⟩ := exists_delta hα hA₁ (fun _ h ↦ hAd (hs₁ h)) hu₁
  have hA₂A {q : ZFSet.{u}} (h : q ∈ A₂) : q ∈ A := hs₁ (hs₂ h)
  have hd {q : ZFSet.{u}} (h : q ∈ A₂) := hAd (hA₂A h)
  obtain ⟨β, hβ⟩ : ∃ β, IsRootStage D B η ρ β := by
    obtain ⟨q, hq, q', hq', hne⟩ := exists_ne_of_uncountable hA₂ hu₂
    exact exists_isRootStage hη hηT (hd hq) (hAn q (hA₂A hq)).2 (hAn q' (hA₂A hq')).2
      (hρ q hq q' hq' hne)
  obtain ⟨p, hp, p', hp', hne, z₀, hz₀, hzp, hzp'⟩ := exists_compat hα hβ.index
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβ.subset h)) hA₂ (fun _ h ↦ hd h) hu₂
  obtain ⟨hηp, k, L, hnp⟩ := hAn p (hA₂A hp)
  obtain ⟨hηp', k', L', hnp'⟩ := hAn p' (hA₂A hp')
  have hstem := hst p (hs₂ hp) p' (hs₂ hp')
  obtain rfl : k = k' := (hnp.stem η hηp hηT).unique (hstem ▸ hnp'.stem η hηp' hηT)
  have hr := hρ p hp p' hp' hne
  obtain ⟨t, ht', h⟩ := exists_below (m := 2) (s := D.st η (apply p η))
    (p := fun v ↦ if v = 0 then p else p') (L := fun v ↦ if v = 0 then L else L') ok ht hη hηT hg
    hβ hz₀ (by omega) (fun v _ ↦ by split; exacts [hd hp, hd hp'])
    (fun v _ ↦ by split <;> assumption) (fun v _ ↦ by split <;> assumption)
    (fun v _ ↦ by split; exacts [rfl, hstem.symm])
    (fun v _ γ hγ ↦ by
      obtain ⟨h, h'⟩ := ZFSet.mem_inter.mp (hr.symm ▸ hγ : γ ∈ dom p ∩ dom p')
      split <;> assumption)
    (fun v _ v' _ hne ↦ by
      split <;> split
      · omega
      · exact hr
      · rw [← hr]
        exact ZFSet.ext fun x ↦ by simp only [ZFSet.mem_inter, and_comm]
      · omega) fun v _ ↦ by split <;> assumption
  have h0 : Below D B t p := h 0 (by omega)
  have h1 : Below D B t p' := h 1 (by omega)
  have hrd {x : ZFSet.{u}} (hx : x ∈ fsDomain N.carrier (insert η η)) :=
    Book.restrict_mem_domain hα hi (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hx
  exact ⟨p, hA₂A hp, p', hA₂A hp', hne, restrict t η, hrd ht',
    (h0.restrict hα ht' (hd hp) hi).le ht hi (hrd ht') (hrd (hd hp)),
    (h1.restrict hα ht' (hd hp') hi).le ht hi (hrd ht') (hrd (hd hp')), apply t η,
    ((cond_spec hα ht').2.2.2 η (h0.dom hηp)).1, fun K hK htK ↦
      ⟨(h0.rel η hηp hη K hK htK).1 hηT, (h1.rel η hηp' hη K hK htK).1 hηT⟩⟩

end TopologyByExample.Forcing.MixedTower
