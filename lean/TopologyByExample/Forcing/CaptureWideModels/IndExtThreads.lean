/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtDef
public import TopologyByExample.Forcing.CaptureHull.Names

/-!
# `M₀ ⊆ M₀[G]` and `IsElemGeneric` for the master pattern filter

Completes the `GoodCutModel` → `N = M₀[s.G]` → `T₀`-generic pattern filter
interface from `notes/forcing/eight-models/extensions.md` lines 59–74:

1. `elemSubmodel_check_mem`: any elementary submodel `M₀ ≺ H(θ)^V`
   (`θ` regular uncountable, `aleph1In V ∈ θ`) is closed under `check a x`
   (reusing `CaptureHull.check_formula` and `check_mem_heredCardLtIn`).
2. `GoodCutModel.M₀_subset_middleSubmodel`: every `x ∈ gm.M₀` belongs to
   `gm.middleSubmodel = M₀[s.G]`.
3. `GoodCutModel.threadsFilter_meets_dense`: `gm.threadsFilter` meets every
   dense subset of `threads s.generic` belonging to `gm.middleSubmodel`
   (taking `insert u a` before intersecting with `p₁`, then calling
   `exists_marked_override` and `gm.master`).
4. `GoodCutModel.threadsFilter_isElemGeneric`: packages `threadsFilter_filter`
   and `threadsFilter_meets_dense` into `IsElemGeneric (threads s.generic)
   gm.middleSubmodel gm.threadsFilter`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide CaptureTheta
open CaptureHull ZFFormula

/-- Any elementary submodel `M₀ ≺ H(θ)^V` (`θ` regular uncountable, `aleph1In V ∈ θ`)
is closed under `check a x`. -/
theorem elemSubmodel_check_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ M₀ a x : ZFSet.{u}} (hθM : θ ∈ V) (hθReg : IsRegularCardinalIn V θ)
    (h1θ : aleph1In V ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn V θ) M₀)
    (ha : a ∈ M₀) (hx : x ∈ M₀) :
    check a x ∈ M₀ := by
  have hSz : Size V θ := ⟨hθM, hθReg, h1θ⟩
  have hcm : check a x ∈ heredCardLtIn V θ :=
    check_mem_heredCardLtIn hSz.mem hSz.regular hSz.omega (hEl.1 ha) (hEl.1 hx)
  obtain ⟨φ, hφ⟩ := check_formula.{u}
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | _ => x
  have hρ (i : ℕ) : ρ i ∈ M₀ := by cases i <;> assumption
  refine elemSubmodel_mem_of_unique_def hEl hρ hcm (φ := φ) fun y hy ↦ ?_
  exact hφ V hSz (envCons y ρ) (fun i ↦ by cases i <;> [exact hy; exact hEl.1 (hρ _)])

namespace GoodCutModel

variable {s : WideSource.{u}} {θ : ZFSet.{u}} (gm : GoodCutModel s θ)

/-- Every element of `gm.M₀` belongs to `gm.middleSubmodel = M₀[s.G]`. -/
theorem M₀_subset_middleSubmodel (h1θ : aleph1In s.ground.carrier ∈ θ)
    {x : ZFSet.{u}} (hx : x ∈ gm.M₀) : x ∈ gm.middleSubmodel := by
  let P_prep := prep (aleph2In_mem (M := s.ground.carrier)) true
  have h0M₀ : (∅ : ZFSet.{u}) ∈ gm.M₀ :=
    elemSubmodel_empty_mem gm.theta_mem gm.theta_reg gm.omega_mem_theta
      gm.M₀_elem.2.2 ⟨x, hx⟩
  have honeM₀ : P_prep.one ∈ gm.M₀ := by
    have : P_prep.one = ∅ := rfl
    rwa [this]
  have hck : check P_prep.one x ∈ gm.M₀ :=
    elemSubmodel_check_mem gm.theta_mem gm.theta_reg h1θ gm.M₀_elem.2.2 honeM₀ hx
  exact (mem_genericSubmodel_iff P_prep s.generic.one_mem).mpr
    ⟨check P_prep.one x, hck, isName_check P_prep.one_mem_P x, val_check s.generic.one_mem x⟩

/-- `gm.threadsFilter` meets every dense subset of `threads s.generic`
belonging to `gm.middleSubmodel`, given a `gm.M₀`-internal witness set `E ∈ gm.M₀`
capturing compatibility with `p₁` and a forced dense member `u' ⊆ u`. -/
theorem threadsFilter_meets_dense
    (h1θ : aleph1In s.ground.carrier ∈ θ)
    (hτ_dense : ∀ D ∈ gm.middleSubmodel, (threads s.generic).IsDense D →
      ∃ τ ∈ gm.M₀, IsName (prep (aleph2In_mem (M := s.ground.carrier)) true).P τ ∧
        val s.G τ = D ∧
        ∃ p₁ ∈ s.G, p₁ ∈ gm.M₀ ∧
          (∀ G', ∀ hG' : IsGeneric (prep (aleph2In_mem (M := s.ground.carrier)) true) G',
            p₁ ∈ G' → (threads hG').IsDense (val G' τ)) ∧
          ZFSet.sep (fun p ↦ ∃ a ∈ (prep (aleph2In_mem (M := s.ground.carrier)) true).P,
            ∃ u ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
              p = ZFSet.pair a u ∧
              (¬ (prep (aleph2In_mem (M := s.ground.carrier)) true).Compat a p₁ ∨
                ((prep (aleph2In_mem (M := s.ground.carrier)) true).Le a p₁ ∧
                  ∃ u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
                    u' ⊆ u ∧ u' ∈ a ∧
                    ForcesMem (prep (aleph2In_mem (M := s.ground.carrier)) true) a
                      (check (prep (aleph2In_mem (M := s.ground.carrier)) true).one u') τ)))
            (distinguished (aleph2In_mem (M := s.ground.carrier))).P ∈ gm.M₀)
    (hu'_in_M₀ : ∀ a ∈ gm.M₀, ∀ u ∈ gm.M₀, ∀ τ ∈ gm.M₀,
      (∃ u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
        u' ⊆ u ∧ u' ∈ a ∧
        ForcesMem (prep (aleph2In_mem (M := s.ground.carrier)) true) a
          (check (prep (aleph2In_mem (M := s.ground.carrier)) true).one u') τ) →
      ∃ u' ∈ gm.M₀, u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true ∧
        u' ⊆ u ∧ u' ∈ a ∧
        ForcesMem (prep (aleph2In_mem (M := s.ground.carrier)) true) a
          (check (prep (aleph2In_mem (M := s.ground.carrier)) true).one u') τ)
    {D : ZFSet.{u}} (hDN : D ∈ gm.middleSubmodel)
    (hDD : (threads s.generic).IsDense D) :
    ∃ u' ∈ gm.threadsFilter, u' ∈ D := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  let Q_dist := distinguished hκ
  obtain ⟨τ, hτM₀, hτName, hτVal, p₁, hp₁G, _, hp₁D, hE_M₀⟩ := hτ_dense D hDN hDD
  have hτ_m : τ ∈ s.ground.carrier :=
    TransitiveModel.trans (heredCardLtIn_mem gm.theta_mem) (gm.M₀_elem.2.2.1 hτM₀)
  let E := ZFSet.sep (fun p ↦ ∃ a ∈ P_prep.P,
    ∃ u ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
      p = ZFSet.pair a u ∧
      (¬ P_prep.Compat a p₁ ∨
        (P_prep.Le a p₁ ∧
          ∃ u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
            u' ⊆ u ∧ u' ∈ a ∧ ForcesMem P_prep a (check P_prep.one u') τ)))
    Q_dist.P
  have hE_dense : Q_dist.IsDense E := by
    intro p hp
    obtain ⟨a, _, u, _, rfl⟩ := ZFSet.mem_prod.mp (marked_sub hκ true hp)
    have hm : Marked hκ a u true := mem_marked.mp hp
    have hins_le : P_prep.Le (insert u a) a := insert_prep hm.family hm.assignment hm.coherent
    have hmq_ins : Marked hκ (insert u a) u true :=
      ⟨hins_le.mem_left, hm.assignment,
       fun s₀ hs₀ k hk ↦ (ZFSet.mem_insert_iff.mp hs₀).elim
         (fun he ↦ he ▸ hk) (fun h ↦ hm.covers s₀ h hk),
       fun s₀ hs₀ ↦ (ZFSet.mem_insert_iff.mp hs₀).elim
         (fun he ↦ by
           subst he; exact coherent_self ((mem_assignments hκ).mp hm.assignment).2.2.1)
         (fun h ↦ hm.coherent s₀ h)⟩
    have hle_ins : Q_dist.Le (ZFSet.pair (insert u a) u) (ZFSet.pair a u) :=
      (marked_le hmq_ins hm).mpr ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h⟩
    by_cases hc : P_prep.Compat (insert u a) p₁
    · obtain ⟨a₁, ha₁P, ha₁_ins, ha₁p₁⟩ := hc
      obtain ⟨G', hG', ha₁G'⟩ := exists_generic s.ground P_prep ha₁P
      have hp₁G' : p₁ ∈ G' := hG'.upward ha₁G' ha₁p₁.mem_right ha₁p₁
      have hu_a₁ : u ∈ a₁ := (prep_le.mp ha₁_ins).2.2 (ZFSet.mem_insert _ _)
      have hu_th : u ∈ (threads hG').P :=
        (threads_P hG').symm ▸ mem_anchors.mpr ⟨a₁, ha₁G', hu_a₁⟩
      obtain ⟨u', hu'D, hu'u⟩ := hp₁D G' hG' hp₁G' u hu_th
      have hu'_anch : u' ∈ anchors hG' := (threads_P hG') ▸ hu'u.mem_left
      have hu'_ass : u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true :=
        anchors_sub hG' hu'_anch
      have hu'_m : u' ∈ s.ground.carrier := ((mem_assignments hκ).mp hu'_ass).1
      obtain ⟨b₁, hb₁G', hu'b₁⟩ := mem_anchors.mp hu'_anch
      have hfm_ex : ∃ b₂ ∈ G', ForcesMem P_prep b₂ (check P_prep.one u') τ := by
        have htr := truth_mem hG' (check_mem P_prep.one_mem hu'_m) hτ_m
          (isName_check P_prep.one_mem_P u') hτName
        rw [val_check hG'.one_mem] at htr
        exact htr.mp hu'D
      obtain ⟨b₂, hb₂G', hfm₂⟩ := hfm_ex
      obtain ⟨b₃, hb₃G', hb₃a₁, hb₃b₁⟩ := hG'.directed ha₁G' hb₁G'
      obtain ⟨a₂, ha₂G', ha₂b₃, ha₂b₂⟩ := hG'.directed hb₃G' hb₂G'
      have ha₂P : a₂ ∈ P_prep.P := hG'.subset ha₂G'
      have ha₂a₁ : P_prep.Le a₂ a₁ := ha₂b₃.trans hb₃a₁
      have ha₂_ins : P_prep.Le a₂ (insert u a) := ha₂a₁.trans ha₁_ins
      have ha₂p₁ : P_prep.Le a₂ p₁ := ha₂a₁.trans ha₁p₁
      have hu'_in_a₂ : u' ∈ a₂ := (prep_le.mp (ha₂b₃.trans hb₃b₁)).2.2 hu'b₁
      have hfm_a₂ : ForcesMem P_prep a₂ (check P_prep.one u') τ :=
        ForcesMem.mono hfm₂ ha₂b₂
      obtain ⟨tb, -, htb_m⟩ := exists_marked_of_prep hκ ha₂P
      have hcoh : Coherent u' tb := (htb_m.coherent u' hu'_in_a₂).symm
      obtain ⟨t', ht'_ass, hu't', ht'_m⟩ := exists_marked_override hκ htb_m hu'_ass hcoh
      have hut' : u ⊆ t' := (System.le_iff.mp hu'u).2.2.trans hu't'
      refine ⟨ZFSet.pair a₂ t',
        ZFSet.mem_sep.mpr ⟨mem_marked.mpr ht'_m, a₂, ha₂P, t', ht'_ass, rfl,
          .inr ⟨ha₂p₁, u', hu'_ass, hu't', hu'_in_a₂, hfm_a₂⟩⟩,
        (marked_le ht'_m hm).mpr
          ⟨fun _ h ↦ (prep_le.mp ha₂_ins).2.2 (ZFSet.mem_insert_of_mem _ h), hut'⟩⟩
    · exact ⟨ZFSet.pair (insert u a) u,
        ZFSet.mem_sep.mpr ⟨mem_marked.mpr hmq_ins, insert u a, hins_le.mem_left, u,
          hm.assignment, rfl, .inl hc⟩,
        hle_ins⟩
  obtain ⟨r, hrE, hrM₀, hqr⟩ := gm.master E hE_M₀ hE_dense
  obtain ⟨_, a, haP, u, _, rfl, hcase⟩ := ZFSet.mem_sep.mp hrE
  obtain ⟨haM₀, huM₀⟩ :=
    elemSubmodel_pair_proj_mem gm.theta_mem gm.theta_reg gm.M₀_elem.2.2 hrM₀
  have hqa : P_prep.Le gm.q a :=
    prep_le.mpr ⟨gm.marked.family, haP,
      ((marked_le gm.marked (mem_marked.mp (distinguished_le.mp hqr).2.1)).mp hqr).1⟩
  have hu_t : u ⊆ gm.t :=
    ((marked_le gm.marked (mem_marked.mp (distinguished_le.mp hqr).2.1)).mp hqr).2
  have haG : a ∈ s.G := s.generic.upward gm.q_mem_G haP hqa
  rcases hcase with hnc | ⟨-, hex_u'⟩
  · exfalso
    obtain ⟨w, hwG, hwa, hwp⟩ := s.generic.directed haG hp₁G
    exact hnc ⟨w, s.generic.subset hwG, hwa, hwp⟩
  · obtain ⟨u', hu'M₀, hu'_ass, hu'u, hu'a, hfm⟩ := hu'_in_M₀ a haM₀ u huM₀ τ hτM₀ hex_u'
    have hu'_P : u' ∈ (threads s.generic).P :=
      (threads_P s.generic).symm ▸ mem_anchors.mpr ⟨a, haG, hu'a⟩
    have hu'_N : u' ∈ gm.middleSubmodel := gm.M₀_subset_middleSubmodel h1θ hu'M₀
    have hu'_D : u' ∈ D := by
      have hu'_m : u' ∈ s.ground.carrier := ((mem_assignments hκ).mp hu'_ass).1
      have htr := truth_mem s.generic (check_mem P_prep.one_mem hu'_m) hτ_m
        (isName_check P_prep.one_mem_P u') hτName
      rw [val_check s.generic.one_mem, hτVal] at htr
      exact htr.mpr ⟨a, haG, hfm⟩
    exact ⟨u', ⟨hu'_P, hu'_N, hu'u.trans hu_t⟩, hu'_D⟩

end GoodCutModel

end TopologyByExample.Forcing.CaptureWideModels
