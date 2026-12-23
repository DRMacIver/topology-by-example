/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeEnd
import TopologyByExample.Forcing.CaptureFinal.NoTreeElim
import TopologyByExample.Forcing.CaptureFinal.NoTreeUniform
import TopologyByExample.Forcing.CaptureHorizontal.Guided
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Unbounded forcing of a binary Souslin tree and upgrade to `ForcesInHTheta`

Proves:
1. `exists_unbounded_tree_forcing`: given a binary Souslin tree `T` in `U_κ = W_κ[J_κ]`
   with name `τ_T` in `L₁.order hH_κ`, finds `r₀ ∈ J_κ` forcing `phiTree` unboundedly
   in `L₁.order hH_κ`, and `p₀ ∈ H_κ` forcing the corresponding uniform forcing formula
   in `L₁.hor hκδ`.
2. `forcesInHTheta_psiHor_of_unbounded`: upgrades unbounded forcing at `(p₀, r₀)` to
   `ForcesInHTheta (L₁.hor hκδ) θ psiHor p₀ [...]` for any `θ` satisfying
   `iterPow_three_step_bounds`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Uniform `ZFFormula` asserting in `W` that `ρ 0 = record Q`, `ρ 5` is a `Q`-name, and
`ρ 1` forces `phiTree` at `[ρ 2, ρ 3, ρ 4, ρ 5]` over `(Q, W)`. -/
theorem exists_unbounded_psiHor :
    ∃ ψ : ZFFormula, ∀ {W : Set ZFSet.{u}} [TransitiveModel W] (Q : ForcingPoset W)
      {r c₀ c₁ c₂ τ : ZFSet.{u}},
      r ∈ W → c₀ ∈ W → c₁ ∈ W → c₂ ∈ W → τ ∈ W →
      (Realize W ψ (envOfList [record Q, r, c₀, c₁, c₂, τ]) ↔
        IsName Q.P τ ∧ Forces Q phiTree.{u} r (envOfList [c₀, c₁, c₂, τ])) := by
  obtain ⟨χ, hχ⟩ := forces_uniform phiTree.{u}
  obtain ⟨φN, hφN⟩ := CaptureHull.name_test.{u}
  obtain ⟨φRec, -, hRec⟩ := pure_isRecord 3 2 1 0
  -- Outer env: `0=rec, 1=r, 2=c₀, 3=c₁, 4=c₂, 5=τ`.
  -- Inner env: `0=o, 1=l, 2=P, 3=rec, 4=r, 5=c₀, 6=c₁, 7=c₂, 8=τ`.
  let φP : ZFFormula :=
    .ex (.ex (.ex (.and φRec (.and (φN.reindex (fun | 0 => 2 | _ => 8))
      (χ.reindex (fun
        | 0 => 2 | 1 => 1 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 9))))))
  refine ⟨φP, fun {W} _ Q {r c₀ c₁ c₂ τ} hr hc₀ hc₁ hc₂ hτ ↦ ?_⟩
  have h1W : Q.one ∈ W := TransitiveModel.trans Q.P_mem Q.one_mem_P
  have hrecW : record Q ∈ W := record_mem Q
  have h0W : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have hmem_e {p l o : ZFSet.{u}} (hp : p ∈ W) (hl : l ∈ W) (ho : o ∈ W) (i : ℕ) :
      envCons o (envCons l (envCons p (envOfList [record Q, r, c₀, c₁, c₂, τ]))) i ∈ W := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [ho, hl, hp, hrecW, hr, hc₀, hc₁, hc₂, hτ, h0W]
  have hcomp_eq : envCons Q.one (envCons Q.le (envCons Q.P
      (envOfList [record Q, r, c₀, c₁, c₂, τ]))) ∘
      (fun | 0 => 2 | 1 => 1 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 9) =
      envCons Q.P (envCons Q.le (envCons r (envOfList [c₀, c₁, c₂, τ]))) := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> simp [envOfList]
  have hcomp_N : envCons Q.one (envCons Q.le (envCons Q.P
      (envOfList [record Q, r, c₀, c₁, c₂, τ]))) ∘
      (fun | 0 => 2 | _ => 8) = fun | 0 => Q.P | _ => τ := by
    funext i; cases i <;> rfl
  have hmem_χ (i : ℕ) :
      envCons Q.P (envCons Q.le (envCons r (envOfList [c₀, c₁, c₂, τ]))) i ∈ W := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _
    exacts [Q.P_mem, Q.le_mem, hr, hc₀, hc₁, hc₂, hτ, h0W]
  have hshift : (fun i ↦ envCons Q.P (envCons Q.le (envCons r (envOfList [c₀, c₁, c₂, τ])))
      (i + 3)) = envOfList [c₀, c₁, c₂, τ] := by
    funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
  have hisName_iff : Realize W φN (fun | 0 => Q.P | _ => τ) ↔ IsName Q.P τ := by
    rw [hφN W (fun _ _ a b ↦ TransitiveModel.trans a b) _
      (fun i ↦ by cases i <;> [exact Q.P_mem; exact hτ])]
    constructor
    · rintro ⟨S, -, hx, hs⟩
      exact IsNameSet.isName (fun a ha z hz ↦ by
        obtain ⟨σ, p, he, ht, hp⟩ := hs _ ha _ hz; exact ⟨σ, ht, p, hp, he⟩) hx
    · intro hn
      obtain ⟨S, hs, hxs, hv⟩ := IsName.exists_nameSet_mem Q.P_mem hτ hn
      exact ⟨S, hs, hxs, fun a ha z hz ↦ by
        obtain ⟨σ, ht, p, hp, he⟩ := hv a ha z hz; exact ⟨σ, p, he, ht, hp⟩⟩
  constructor
  · rintro ⟨p, hp, l, hl, o, ho, htr, hRN, hR⟩
    have htr' := (hRec W (fun _ _ a b ↦ TransitiveModel.trans a b) _
      (hmem_e hp hl ho)).mp htr
    obtain ⟨rfl, hlo⟩ := ZFSet.pair_inj.mp htr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlo
    rw [realize_reindex, hcomp_N] at hRN
    rw [realize_reindex, hcomp_eq] at hR
    have hF := (hχ Q _ hmem_χ rfl rfl).mp hR
    exact ⟨hisName_iff.mp hRN, by rwa [hshift] at hF⟩
  · rintro ⟨hN, hF⟩
    refine ⟨Q.P, Q.P_mem, Q.le, Q.le_mem, Q.one, h1W,
      (hRec W (fun _ _ a b ↦ TransitiveModel.trans a b) _
        (hmem_e Q.P_mem Q.le_mem h1W)).mpr rfl, ?_, ?_⟩
    · rw [realize_reindex, hcomp_N]; exact hisName_iff.mpr hN
    · rw [realize_reindex, hcomp_eq]
      exact (hχ Q _ hmem_χ rfl rfl).mpr (by rwa [hshift])

/-- Equivalence between `Realize U phiTree [ω, ω₁, 2, T]` and `IsBinarySouslinTreeIn U T`. -/
theorem realize_phiTree_iff {U : Set ZFSet.{u}} [TransitiveModel U] {T : ZFSet.{u}}
    (hTU : T ∈ U) :
    Realize U phiTree.{u} (envOfList [ZFSet.omega.{u}, aleph1In U, zfNat.{u} 2, T]) ↔
      IsBinarySouslinTreeIn U T := by
  have hmem (i : ℕ) : envOfList [ZFSet.omega.{u}, aleph1In U, zfNat.{u} 2, T] i ∈ U := by
    rcases i with _ | _ | _ | _ | _
    exacts [omega_mem, aleph1In_mem, TransitiveModel.trans omega_mem (zfNat_mem_omega 2),
      hTU, empty_mem U]
  have hspec := exists_phiTree.{u}.choose_spec U (fun _ _ a b ↦ TransitiveModel.trans a b) _ hmem
  rw [phiTree, hspec]
  simp only [envOfList, List.getD_cons_zero, List.getD_cons_succ, IsBinarySouslinTreeIn]
  constructor
  · rintro ⟨h1, ⟨t₀, ht₀, -⟩, h3, h4, h5, h6⟩
    refine ⟨fun t ht ↦ ?_, fun he ↦ ZFSet.notMem_empty t₀ (he ▸ ht₀),
      fun t ht β hβ ↦ ?_, fun t ht b hb ↦ ?_,
      fun t ht β hβ hsub ↦ ?_, fun A hAU hAT hanti ↦ h6 A hAU hAT hanti⟩
    · obtain ⟨α, hα, hf⟩ := h1 t ht
      exact ⟨α, hα, hf⟩
    · obtain ⟨α, hα, hfn⟩ := h1 t ht
      have hdom_eq : dom t = α := by
        ext γ; simp only [mem_dom]; constructor
        · rintro ⟨b, hb⟩
          obtain ⟨a, ha, _, _, he⟩ := ZFSet.mem_prod.mp (hfn.1 hb)
          exact (ZFSet.pair_inj.mp he).1 ▸ ha
        · intro hγ; obtain ⟨b, hb, -⟩ := hfn.2 γ hγ; exact ⟨b, hb⟩
      have hβα : β ∈ α := hdom_eq ▸ hβ
      obtain ⟨b₀, hb₀t, -⟩ := hfn.2 β hβα
      have hb₀2 : b₀ ∈ zfNat 2 := by
        obtain ⟨_, _, c, hc, he⟩ := ZFSet.mem_prod.mp (hfn.1 hb₀t)
        exact (ZFSet.pair_inj.mp he).2 ▸ hc
      obtain ⟨s, hs, hsub, hsup⟩ := h3 t ht β (isOrdinal_aleph1In.mem_trans hβα hα)
        ⟨b₀, hb₀2, hb₀t⟩
      have heq : s = ZFSet.sep (fun p ↦ ∃ γ ∈ β, ∃ b ∈ zfNat 2, p = ZFSet.pair γ b) t :=
        ZFSet.ext fun p ↦ by
          rw [ZFSet.mem_sep]; exact ⟨fun hp ↦ hsub p hp, fun ⟨hpt, h⟩ ↦ hsup p hpt h⟩
      exact heq ▸ hs
    · obtain ⟨α, hα, hfn⟩ := h1 t ht
      have hdom_eq : dom t = α := by
        ext γ; simp only [mem_dom]; constructor
        · rintro ⟨c, hc⟩
          obtain ⟨a, ha, _, _, he⟩ := ZFSet.mem_prod.mp (hfn.1 hc)
          exact (ZFSet.pair_inj.mp he).1 ▸ ha
        · intro hγ; obtain ⟨c, hc, -⟩ := hfn.2 γ hγ; exact ⟨c, hc⟩
      obtain ⟨s, hs, hsub, ⟨q, hqs, hqe⟩, hsup⟩ := h4 t ht b hb α hα hfn
      have heq : s = insert (ZFSet.pair (dom t) b) t := ZFSet.ext fun p ↦ by
        rw [ZFSet.mem_insert_iff, hdom_eq]; constructor
        · intro hp; rcases hsup p hp with hpt | rfl
          · exact .inr hpt
          · exact .inl rfl
        · rintro (rfl | hpt)
          · exact hqe ▸ hqs
          · exact hsub p hpt
      exact heq ▸ hs
    · obtain ⟨s, hs, hsf, hts⟩ := h5 t ht β hβ (fun p hp ↦ by
        obtain ⟨α, _, hfn⟩ := h1 t ht
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
        exact ⟨a, hsub (mem_dom.mpr ⟨b, hp⟩), b, hb, rfl⟩)
      have hdom_s : dom s = β := by
        ext γ; simp only [mem_dom]; constructor
        · rintro ⟨b, hb⟩
          obtain ⟨a, ha, _, _, he⟩ := ZFSet.mem_prod.mp (hsf.1 hb)
          exact (ZFSet.pair_inj.mp he).1 ▸ ha
        · intro hγ; obtain ⟨b, hb, -⟩ := hsf.2 γ hγ; exact ⟨b, hb⟩
      exact ⟨s, hs, hdom_s, hts⟩
  · rintro ⟨h1, hne, h3, h4, h5, h6⟩
    have hex : ∃ t₀, t₀ ∈ T := by
      by_contra hn; push Not at hn; exact hne (ZFSet.ext fun x ↦ ⟨fun h ↦ (hn x h).elim,
        fun h ↦ (ZFSet.notMem_empty x h).elim⟩)
    obtain ⟨t₀, ht₀⟩ := hex
    refine ⟨h1, ⟨t₀, ht₀, trivial⟩, fun t ht β _ ⟨b₀, _, hb₀⟩ ↦ ?_, fun t ht b hb α _ hfn ↦ ?_,
      fun t ht β hβ hsub ↦ ?_, h6⟩
    · have hβd : β ∈ dom t := mem_dom.mpr ⟨b₀, hb₀⟩
      refine ⟨ZFSet.sep (fun p ↦ ∃ γ ∈ β, ∃ b ∈ zfNat 2, p = ZFSet.pair γ b) t, h3 t ht β hβd,
        fun p hp ↦ ZFSet.mem_sep.mp hp, fun p hpt hp' ↦ ZFSet.mem_sep.mpr ⟨hpt, hp'⟩⟩
    · have hdom_eq : dom t = α := by
        ext γ; simp only [mem_dom]; constructor
        · rintro ⟨c, hc⟩
          obtain ⟨a, ha, _, _, he⟩ := ZFSet.mem_prod.mp (hfn.1 hc)
          exact (ZFSet.pair_inj.mp he).1 ▸ ha
        · intro hγ; obtain ⟨c, hc, -⟩ := hfn.2 γ hγ; exact ⟨c, hc⟩
      refine ⟨insert (ZFSet.pair (dom t) b) t, h4 t ht b hb,
        fun p hp ↦ ZFSet.mem_insert_of_mem _ hp,
        ⟨ZFSet.pair (dom t) b, ZFSet.mem_insert _ _, by rw [hdom_eq]⟩,
        fun p hp ↦ (ZFSet.mem_insert_iff.mp hp).symm.imp id (fun h ↦ by rwa [hdom_eq] at h)⟩
    · obtain ⟨s, hs, hds, hts⟩ := h5 t ht β hβ fun γ hγ ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp hγ
        obtain ⟨γ', hγ', _, _, he⟩ := hsub _ hb
        exact (ZFSet.pair_inj.mp he).1 ▸ hγ'
      refine ⟨s, hs, ?_, hts⟩
      obtain ⟨α, _, hsf⟩ := h1 s hs
      have hdom_s : dom s = α := by
        ext γ; simp only [mem_dom]; constructor
        · rintro ⟨b, hb⟩
          obtain ⟨a, ha, _, _, he⟩ := ZFSet.mem_prod.mp (hsf.1 hb)
          exact (ZFSet.pair_inj.mp he).1 ▸ ha
        · intro hγ; obtain ⟨b, hb, -⟩ := hsf.2 γ hγ; exact ⟨b, hb⟩
      exact hdom_s.symm.trans hds ▸ hsf

/-- Extract `r₀ ∈ J_κ` forcing `phiTree [check ∅ ω, check ∅ ω₁^M, check ∅ 2, τ_T]` unboundedly
in `L₁.order hH_κ`. -/
theorem exists_unbounded_tree_forcing {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}}
    (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {τ_T : ZFSet.{u}}
    (hτW : τ_T ∈ ((sd.toSource.layout hg).world hH_κ).carrier)
    (hτN : IsName ((sd.toSource.layout hg).order hH_κ).P τ_T)
    {T : ZFSet.{u}} (hτVal : val J_κ τ_T = T)
    (hT : IsBinarySouslinTreeIn
      (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T) :
    let L₁ := sd.toSource.layout hg
    let O := L₁.order hH_κ
    let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
    let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
    let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
    ∃ r₀ ∈ J_κ, Forces O phiTree.{u} r₀ (envOfList [c₀, c₁, c₂, τ_T]) := by
  let L₁ := sd.toSource.layout hg
  let hκδ := sd.toSource.last hg
  let O := L₁.order hH_κ
  let W_κ := L₁.world hH_κ
  let U := W_κ.extend O hJ_κ
  let : TransitiveModel (M.extend _ hg).carrier := (M.extend _ hg).model
  let : TransitiveModel W_κ.carrier := W_κ.model
  let : TransitiveModel U.carrier := U.model
  have h1N : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier := sd.toSource.first hg
  have h1W : aleph1In W_κ.carrier = aleph1In M.carrier :=
    (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH_κ).trans h1N
  have hord_cc := layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH_κ
  have hord_nn := noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ)
  have h1U : aleph1In U.carrier = aleph1In M.carrier :=
    (omegaCovers_of_noNew_aleph2CC _ _ hord_nn hord_cc hJ_κ).aleph1.trans h1W
  have hO1 : O.one = ∅ := (L₁.live hH_κ).top
  have hsub_MN : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hsub_NW : (M.extend _ hg).carrier ⊆ W_κ.carrier := subset_genericExtension _ hH_κ.one_mem
  let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
  let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
  let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
  have hcM : ∀ x ∈ M.carrier, check (∅ : ZFSet.{u}) x ∈ M.carrier := fun x hx ↦
    check_mem (empty_mem M.carrier) hx
  have hρO_mem (i : ℕ) : envOfList [c₀, c₁, c₂, τ_T] i ∈ W_κ.carrier := by
    rcases i with _ | _ | _ | _ | _
    exacts [hsub_NW (hsub_MN (hcM _ omega_mem)), hsub_NW (hsub_MN (hcM _ aleph1In_mem)),
      hsub_NW (hsub_MN (hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))),
      hτW, empty_mem _]
  have hρO_name (i : ℕ) : IsName O.P (envOfList [c₀, c₁, c₂, τ_T] i) := by
    have h1 : (∅ : ZFSet.{u}) ∈ O.P := hO1 ▸ O.one_mem_P
    rcases i with _ | _ | _ | _ | _
    exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _, hτN, isName_empty O.P]
  have hρO_val : (val J_κ ∘ envOfList [c₀, c₁, c₂, τ_T]) =
      envOfList [ZFSet.omega.{u}, aleph1In U.carrier, zfNat.{u} 2, T] := by
    have h1J : (∅ : ZFSet.{u}) ∈ J_κ := hO1 ▸ hJ_κ.one_mem
    funext i; rcases i with _ | _ | _ | _ | _
    · change val J_κ (check ∅ _) = _; rw [val_check h1J]; rfl
    · change val J_κ (check ∅ _) = _; rw [val_check h1J, h1U]; rfl
    · change val J_κ (check ∅ _) = _; rw [val_check h1J]; rfl
    · exact hτVal
    · exact val_empty J_κ
  have hTU : T ∈ U.carrier := ⟨τ_T, hτW, hτN, hτVal⟩
  have hR_U : Realize U.carrier phiTree.{u} (val J_κ ∘ envOfList [c₀, c₁, c₂, τ_T]) := by
    rw [hρO_val]; exact (realize_phiTree_iff hTU).mpr hT
  exact (truth_lemma hJ_κ phiTree.{u} hρO_mem hρO_name).mp hR_U

/-- Extract `p₀ ∈ H_κ` forcing `exists_unbounded_psiHor` unboundedly in `L₁.hor hκδ`. -/
theorem exists_hor_forcing_unbounded {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {r₀ η_r₀ η_T τ_T : ZFSet.{u}}
    (hηr_N : η_r₀ ∈ (M.extend _ hg).carrier)
    (hηT_N : η_T ∈ (M.extend _ hg).carrier)
    (hηr_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_r₀)
    (hηT_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_T)
    (hηr_val : val H_κ η_r₀ = r₀) (hηT_val : val H_κ η_T = τ_T)
    (hτ_isN : IsName ((sd.toSource.layout hg).order hH_κ).P τ_T)
    (hFr₀ : Forces ((sd.toSource.layout hg).order hH_κ) phiTree.{u} r₀
      (envOfList [check (∅ : ZFSet.{u}) ZFSet.omega.{u},
        check (∅ : ZFSet.{u}) (aleph1In M.carrier),
        check (∅ : ZFSet.{u}) (zfNat.{u} 2), τ_T])) :
    let L₁ := sd.toSource.layout hg
    let Q := L₁.hor (sd.toSource.last hg)
    let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
    let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
    let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
    let cc₀ := check (∅ : ZFSet.{u}) c₀
    let cc₁ := check (∅ : ZFSet.{u}) c₁
    let cc₂ := check (∅ : ZFSet.{u}) c₂
    ∃ p₀ ∈ H_κ, Forces Q exists_unbounded_psiHor.{u}.choose p₀
      (envOfList [L₁.code (aleph2In M.carrier), η_r₀, cc₀, cc₁, cc₂, η_T]) := by
  let L₁ := sd.toSource.layout hg
  let N₁ := M.extend _ hg
  let κ := aleph2In M.carrier
  let hκδ := sd.toSource.last hg
  let Q := L₁.hor hκδ
  let O := L₁.order hH_κ
  let W_κ := L₁.world hH_κ
  let : TransitiveModel N₁.carrier := N₁.model
  let : TransitiveModel W_κ.carrier := W_κ.model
  have hQ1 : Q.one = ∅ := (sd.chainAt hg).hor_top hκδ
  have hsub_MN : M.carrier ⊆ N₁.carrier := subset_genericExtension _ hg.one_mem
  let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
  let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
  let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
  let cc₀ := check (∅ : ZFSet.{u}) c₀
  let cc₁ := check (∅ : ZFSet.{u}) c₁
  let cc₂ := check (∅ : ZFSet.{u}) c₂
  have hcM : ∀ x ∈ M.carrier, check (∅ : ZFSet.{u}) x ∈ M.carrier := fun x hx ↦
    check_mem (empty_mem M.carrier) hx
  have hρ_mem (i : ℕ) : envOfList [L₁.code κ, η_r₀, cc₀, cc₁, cc₂, η_T] i ∈ N₁.carrier := by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [L₁.code_mem hκδ, hηr_N, hsub_MN (hcM _ (hcM _ omega_mem)),
      hsub_MN (hcM _ (hcM _ aleph1In_mem)),
      hsub_MN (hcM _ (hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))),
      hηT_N, empty_mem _]
  have hρ_name (i : ℕ) : IsName Q.P (envOfList [L₁.code κ, η_r₀, cc₀, cc₁, cc₂, η_T] i) := by
    have h1 : (∅ : ZFSet.{u}) ∈ Q.P := hQ1 ▸ Q.one_mem_P
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [(L₁.name hκδ).isName, hηr_name, isName_check h1 _, isName_check h1 _,
      isName_check h1 _, hηT_name, isName_empty Q.P]
  have hρ_val : (val H_κ ∘ envOfList [L₁.code κ, η_r₀, cc₀, cc₁, cc₂, η_T]) =
      envOfList [record O, r₀, c₀, c₁, c₂, τ_T] := by
    have h1H : (∅ : ZFSet.{u}) ∈ H_κ := hQ1 ▸ hH_κ.one_mem
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _
    · exact (L₁.live hH_κ).code
    · exact hηr_val
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1H c₀
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1H c₁
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1H c₂
    · exact hηT_val
    · exact val_empty H_κ
  have hRW : Realize W_κ.carrier exists_unbounded_psiHor.{u}.choose
      (val H_κ ∘ envOfList [L₁.code κ, η_r₀, cc₀, cc₁, cc₂, η_T]) := by
    rw [hρ_val]
    exact (exists_unbounded_psiHor.{u}.choose_spec O
      ⟨η_r₀, hηr_N, hηr_name, hηr_val⟩
      (subset_genericExtension _ hH_κ.one_mem (hsub_MN (hcM _ omega_mem)))
      (subset_genericExtension _ hH_κ.one_mem (hsub_MN (hcM _ aleph1In_mem)))
      (subset_genericExtension _ hH_κ.one_mem
        (hsub_MN (hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))))
      ⟨η_T, hηT_N, hηT_name, hηT_val⟩).mpr ⟨hτ_isN, hFr₀⟩
  exact (truth_lemma hH_κ exists_unbounded_psiHor.{u}.choose hρ_mem hρ_name).mp hRW

/-- Helper: inside a single `hor_κ`-generic extension `W = L₁.world hH`, forcing of the
unbounded `psiHor` formula implies `space W θ ⊨ psiHor` at `[c₀, c₁, c₂, record O, val H η_r₀,
val H η_T]`. -/
private theorem realize_psiHor_at_generic {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {θ p₀ η_r₀ η_T : ZFSet.{u}}
    (hθN : Size (M.extend _ hg).carrier θ)
    (hhor_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hWκ_ok : ∀ H (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
      let L₁ := sd.toSource.layout hg
      let W := L₁.world hH
      Size W.carrier θ ∧ Fits (L₁.order hH) θ ∧
      ∀ J (hJ : IsGeneric (L₁.order hH) J),
        let U := W.extend (L₁.order hH) hJ
        letI : TransitiveModel U.carrier := U.model
        Size U.carrier θ ∧
        powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
          space U.carrier θ)
    (hcode_H : (sd.toSource.layout hg).code (aleph2In M.carrier) ∈
      space (M.extend _ hg).carrier θ)
    (hηr_H : η_r₀ ∈ space (M.extend _ hg).carrier θ)
    (hηT_H : η_T ∈ space (M.extend _ hg).carrier θ)
    (hηr_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_r₀)
    (hηT_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_T)
    (hc₀_H : check (∅ : ZFSet.{u}) ZFSet.omega.{u} ∈ space (M.extend _ hg).carrier θ)
    (hc₁_H : check (∅ : ZFSet.{u}) (aleph1In M.carrier) ∈ space (M.extend _ hg).carrier θ)
    (hc₂_H : check (∅ : ZFSet.{u}) (zfNat.{u} 2) ∈ space (M.extend _ hg).carrier θ)
    (hcc₀_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}) ∈
      space (M.extend _ hg).carrier θ)
    (hcc₁_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)) ∈
      space (M.extend _ hg).carrier θ)
    (hcc₂_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)) ∈
      space (M.extend _ hg).carrier θ)
    (hF_unb : Forces ((sd.toSource.layout hg).hor (sd.toSource.last hg))
      exists_unbounded_psiHor.{u}.choose p₀
      (envOfList [(sd.toSource.layout hg).code (aleph2In M.carrier), η_r₀,
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)), η_T]))
    {H : Set ZFSet.{u}}
    (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H)
    (hp₀H : p₀ ∈ H) :
    let L₁ := sd.toSource.layout hg
    let cc₀ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u})
    let cc₁ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier))
    let cc₂ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2))
    Realize (space (L₁.world hH).carrier θ) exists_psiHor.{u}.choose
      (val H ∘ envOfList [cc₀, cc₁, cc₂, L₁.code (aleph2In M.carrier), η_r₀, η_T]) := by
  let L₁ := sd.toSource.layout hg
  let N₁ := M.extend _ hg
  let κ := aleph2In M.carrier
  let hκδ := sd.toSource.last hg
  let Q := L₁.hor hκδ
  let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
  let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
  let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
  let cc₀ := check (∅ : ZFSet.{u}) c₀
  let cc₁ := check (∅ : ZFSet.{u}) c₁
  let cc₂ := check (∅ : ZFSet.{u}) c₂
  have hQ1 : Q.one = ∅ := (sd.chainAt hg).hor_top hκδ
  have hρ_unb_name (i : ℕ) :
      IsName Q.P (envOfList [L₁.code κ, η_r₀, cc₀, cc₁, cc₂, η_T] i) := by
    have h1 : (∅ : ZFSet.{u}) ∈ Q.P := hQ1 ▸ Q.one_mem_P
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [(L₁.name hκδ).isName, hηr_name, isName_check h1 _, isName_check h1 _, isName_check h1 _,
      hηT_name, isName_empty Q.P]
  have hρ_unb_mem (i : ℕ) :
      envOfList [L₁.code κ, η_r₀, cc₀, cc₁, cc₂, η_T] i ∈ N₁.carrier := by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [hθN.sub hcode_H, hθN.sub hηr_H, hθN.sub hcc₀_H, hθN.sub hcc₁_H, hθN.sub hcc₂_H,
      hθN.sub hηT_H, empty_mem _]
  let W := L₁.world hH
  let O := L₁.order hH
  let : TransitiveModel W.carrier := W.model
  have hO1 : O.one = ∅ := (L₁.live hH).top
  have h1H : (∅ : ZFSet.{u}) ∈ H := hQ1 ▸ hH.one_mem
  obtain ⟨hθW, hO_fits, hU_ok⟩ := hWκ_ok H hH
  have h1W : aleph1In W.carrier = aleph1In M.carrier :=
    (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH).trans (sd.toSource.first hg)
  have hord_cc := layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH
  have hord_nn := noNew_of_quiet ((hX₁.preserved hκδ).quiet hH)
  have hRW_unb := (truth_lemma hH exists_unbounded_psiHor.{u}.choose
    hρ_unb_mem hρ_unb_name).mpr ⟨p₀, hp₀H, hF_unb⟩
  have hval_unb : (val H ∘ envOfList [L₁.code κ, η_r₀, cc₀, cc₁, cc₂, η_T]) =
      envOfList [record O, val H η_r₀, c₀, c₁, c₂, val H η_T] := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _
    · exact (L₁.live hH).code
    · rfl
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1H c₀
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1H c₁
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1H c₂
    · rfl
    · exact val_empty H
  rw [hval_unb] at hRW_unb
  have hFO_pair : IsName O.P (val H η_T) ∧
      Forces O phiTree.{u} (val H η_r₀) (envOfList [c₀, c₁, c₂, val H η_T]) :=
    (exists_unbounded_psiHor.{u}.choose_spec O
      ⟨η_r₀, hθN.sub hηr_H, hηr_name, rfl⟩
      (subset_genericExtension _ hH.one_mem (hθN.sub hc₀_H))
      (subset_genericExtension _ hH.one_mem (hθN.sub hc₁_H))
      (subset_genericExtension _ hH.one_mem (hθN.sub hc₂_H))
      ⟨η_T, hθN.sub hηT_H, hηT_name, rfl⟩).mp hRW_unb
  have hτN_O : IsName O.P (val H η_T) := hFO_pair.1
  have hFO : Forces O phiTree.{u} (val H η_r₀)
      (envOfList [c₀, c₁, c₂, val H η_T]) := hFO_pair.2
  have hval_in_space {τ : ZFSet.{u}} (hτH : τ ∈ space N₁.carrier θ) (hτN : IsName Q.P τ) :
      val H τ ∈ space W.carrier θ :=
    val_mem_heredCardLtIn N₁ Q hθN.mem hθN.regular hθN.omega hhor_fits.points hH hτH hτN
  have hval_psi : (val H ∘ envOfList [cc₀, cc₁, cc₂, L₁.code κ, η_r₀, η_T]) =
      envOfList [c₀, c₁, c₂, record O, val H η_r₀, val H η_T] := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero]
      exact val_check h1H c₀
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1H c₁
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1H c₂
    · exact (L₁.live hH).code
    · rfl
    · rfl
    · exact val_empty H
  dsimp only
  rw [hval_psi]
  have hup_space {x : ZFSet.{u}} (hx : x ∈ space N₁.carrier θ) : x ∈ space W.carrier θ := by
    obtain ⟨hxN, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθN.mem hθN.regular.1).mp hx
    exact (mem_heredCardLtIn hθW.mem hθW.regular.1).mpr
      ⟨subset_genericExtension _ hH.one_mem hxN, μ, hμθ,
        HasInjectionIn.in_larger_model hμi (subset_genericExtension _ hH.one_mem)⟩
  refine (exists_psiHor.{u}.choose_spec hθW O (val H η_r₀) c₀ c₁ c₂ (val H η_T) hO_fits
    (hval_in_space hηr_H hηr_name)
    (hup_space hc₀_H) (hup_space hc₁_H) (hup_space hc₂_H)
    (hval_in_space hηT_H hηT_name)).mpr ?_
  have hρO_H (i : ℕ) : envOfList [c₀, c₁, c₂, val H η_T] i ∈ space W.carrier θ := by
    rcases i with _ | _ | _ | _ | _
    exacts [hup_space hc₀_H, hup_space hc₁_H, hup_space hc₂_H,
      hval_in_space hηT_H hηT_name,
      hθW.down (ordinal_mem_heredCardLtIn hθW.mem hθW.regular.1 hθW.omega) ZFSet.omega_zero]
  have hρO_name (i : ℕ) : IsName O.P (envOfList [c₀, c₁, c₂, val H η_T] i) := by
    have h1 : (∅ : ZFSet.{u}) ∈ O.P := hO1 ▸ O.one_mem_P
    rcases i with _ | _ | _ | _ | _
    exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _, hτN_O, isName_empty O.P]
  refine ForcesInHTheta.of_dense hFO.mem_P fun r hrP hrr ↦ ?_
  obtain ⟨J, hJ, hrJ⟩ := exists_generic W O hrP
  let U := W.extend O hJ
  let : TransitiveModel U.carrier := U.model
  obtain ⟨hθU, hPT, hPf⟩ := hU_ok J hJ
  have h1U : aleph1In U.carrier = aleph1In M.carrier :=
    (omegaCovers_of_noNew_aleph2CC _ _ hord_nn hord_cc hJ).aleph1.trans h1W
  have hρO_val : (val J ∘ envOfList [c₀, c₁, c₂, val H η_T]) =
      envOfList [ZFSet.omega.{u}, aleph1In U.carrier, zfNat.{u} 2, val J (val H η_T)] := by
    have h1J : (∅ : ZFSet.{u}) ∈ J := hO1 ▸ hJ.one_mem
    funext i; rcases i with _ | _ | _ | _ | _
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero]
      exact val_check h1J _
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      rw [val_check h1J, h1U]
    · simp only [Function.comp_apply, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact val_check h1J _
    · rfl
    · exact val_empty J
  have hRU_unb : Realize U.carrier phiTree.{u}
      (val J ∘ envOfList [c₀, c₁, c₂, val H η_T]) :=
    (truth_lemma hJ phiTree.{u} (fun i ↦ hθW.sub (hρO_H i)) hρO_name).mpr
      ⟨val H η_r₀, hJ.upward hrJ hFO.mem_P hrr, hFO⟩
  have hTU : val J (val H η_T) ∈ U.carrier :=
    ⟨val H η_T, hθW.sub (hval_in_space hηT_H hηT_name), hρO_name 3, rfl⟩
  have hT_bst : IsBinarySouslinTreeIn U.carrier (val J (val H η_T)) :=
    (realize_phiTree_iff hTU).mp (hρO_val ▸ hRU_unb)
  have hTsub : val J (val H η_T) ⊆ binPairs U.carrier := fun x hx ↦ by
    have hx' := souslin_subset_binPairs_ground hord_nn hJ (h1U.trans h1W.symm) hTU hT_bst hx
    obtain ⟨hxm, hxs⟩ := (mem_powersetIn (prod_mem aleph1In_mem
      (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mp hx'
    exact (mem_powersetIn (prod_mem aleph1In_mem
      (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mpr
      ⟨subset_genericExtension _ hJ.one_mem hxm, (h1U.trans h1W.symm).symm ▸ hxs⟩
  have hTH : val J (val H η_T) ∈ space U.carrier θ :=
    val_mem_heredCardLtIn W O hθW.mem hθW.regular hθW.omega hO_fits.points hJ
      (hval_in_space hηT_H hηT_name) (hρO_name 3)
  have hRU_H : Realize (space U.carrier θ) phiTree.{u}
      (val J ∘ envOfList [c₀, c₁, c₂, val H η_T]) := by
    rw [hρO_val]
    exact (realize_phiTree_space_iff hθU (h1U ▸ (sd.toSource.first hg ▸ hθN.large))
      hPT hPf hTH hTsub).mpr hT_bst
  obtain ⟨r', hr'J, hFr'⟩ :=
    (truth_lemma_heredCardLtIn W O hθW.mem hθW.regular hθW.omega hO_fits.power hJ
      phiTree.{u} hρO_H hρO_name).mp hRU_H
  obtain ⟨r'', hr''J, hle1, hle2⟩ := hJ.directed hrJ hr'J
  exact ⟨r'', hJ.subset hr''J, hle1, hFr'.mono hle2⟩

/-- Upgrade unbounded forcing of `phiTree` at `(p₀, r₀)` to
`ForcesInHTheta (L₁.hor hκδ) θ psiHor p₀ [...]` for any `θ` satisfying the 3-step tower
bounds (`iterPow_three_step_bounds`). -/
theorem forcesInHTheta_psiHor_of_unbounded {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {θ p₀ η_r₀ η_T : ZFSet.{u}}
    (hθN : Size (M.extend _ hg).carrier θ)
    (hhor_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hWκ_ok : ∀ H (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
      let L₁ := sd.toSource.layout hg
      let W := L₁.world hH
      Size W.carrier θ ∧ Fits (L₁.order hH) θ ∧
      ∀ J (hJ : IsGeneric (L₁.order hH) J),
        let U := W.extend (L₁.order hH) hJ
        letI : TransitiveModel U.carrier := U.model
        Size U.carrier θ ∧
        powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
          space U.carrier θ)
    (hp₀P : p₀ ∈ ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P)
    (hcode_H : (sd.toSource.layout hg).code (aleph2In M.carrier) ∈
      space (M.extend _ hg).carrier θ)
    (hηr_H : η_r₀ ∈ space (M.extend _ hg).carrier θ)
    (hηT_H : η_T ∈ space (M.extend _ hg).carrier θ)
    (hηr_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_r₀)
    (hηT_name : IsName ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P η_T)
    (hc₀_H : check (∅ : ZFSet.{u}) ZFSet.omega.{u} ∈ space (M.extend _ hg).carrier θ)
    (hc₁_H : check (∅ : ZFSet.{u}) (aleph1In M.carrier) ∈ space (M.extend _ hg).carrier θ)
    (hc₂_H : check (∅ : ZFSet.{u}) (zfNat.{u} 2) ∈ space (M.extend _ hg).carrier θ)
    (hcc₀_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}) ∈
      space (M.extend _ hg).carrier θ)
    (hcc₁_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)) ∈
      space (M.extend _ hg).carrier θ)
    (hcc₂_H : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)) ∈
      space (M.extend _ hg).carrier θ)
    (hF_unb : Forces ((sd.toSource.layout hg).hor (sd.toSource.last hg))
      exists_unbounded_psiHor.{u}.choose p₀
      (envOfList [(sd.toSource.layout hg).code (aleph2In M.carrier), η_r₀,
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)), η_T])) :
    let L₁ := sd.toSource.layout hg
    let Q := L₁.hor (sd.toSource.last hg)
    let cc₀ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u})
    let cc₁ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier))
    let cc₂ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2))
    ForcesInHTheta Q θ exists_psiHor.{u}.choose p₀
      (envOfList [cc₀, cc₁, cc₂, L₁.code (aleph2In M.carrier), η_r₀, η_T]) := by
  let L₁ := sd.toSource.layout hg
  let N₁ := M.extend _ hg
  let κ := aleph2In M.carrier
  let hκδ := sd.toSource.last hg
  let Q := L₁.hor hκδ
  let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
  let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
  let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
  let cc₀ := check (∅ : ZFSet.{u}) c₀
  let cc₁ := check (∅ : ZFSet.{u}) c₁
  let cc₂ := check (∅ : ZFSet.{u}) c₂
  have hQ1 : Q.one = ∅ := (sd.chainAt hg).hor_top hκδ
  have hρ_name (i : ℕ) : IsName Q.P (envOfList [cc₀, cc₁, cc₂, L₁.code κ, η_r₀, η_T] i) := by
    have h1 : (∅ : ZFSet.{u}) ∈ Q.P := hQ1 ▸ Q.one_mem_P
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _, (L₁.name hκδ).isName,
      hηr_name, hηT_name, isName_empty Q.P]
  have hρ_H (i : ℕ) :
      envOfList [cc₀, cc₁, cc₂, L₁.code κ, η_r₀, η_T] i ∈ space N₁.carrier θ := by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [hcc₀_H, hcc₁_H, hcc₂_H, hcode_H, hηr_H, hηT_H,
      hθN.down (ordinal_mem_heredCardLtIn hθN.mem hθN.regular.1 hθN.omega) ZFSet.omega_zero]
  refine ForcesInHTheta.of_dense hp₀P fun q hqP hqp ↦ ?_
  obtain ⟨H, hH, hqH⟩ := exists_generic N₁ Q hqP
  have hp₀H : p₀ ∈ H := hH.upward hqH hp₀P hqp
  have hR := realize_psiHor_at_generic sd hg hX₁ hθN hhor_fits hWκ_ok hcode_H hηr_H hηT_H
    hηr_name hηT_name hc₀_H hc₁_H hc₂_H hcc₀_H hcc₁_H hcc₂_H hF_unb hH hp₀H
  obtain ⟨p', hp'H, hFp'⟩ :=
    (truth_lemma_heredCardLtIn N₁ Q hθN.mem hθN.regular hθN.omega hhor_fits.power hH
      exists_psiHor.{u}.choose hρ_H hρ_name).mp hR
  obtain ⟨p'', hp''H, hle1, hle2⟩ := hH.directed hqH hp'H
  exact ⟨p'', hH.subset hp''H, hle1, hFp'.mono hle2⟩

end TopologyByExample.Forcing.CaptureFinal
