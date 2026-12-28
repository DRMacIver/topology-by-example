/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Limit
public import TopologyByExample.Forcing.TestSystems.Quotient
public import TopologyByExample.Forcing.TestSystems.LastValue
import all TopologyByExample.Forcing.TestSystems.LastValue
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PPoint.LimitOrder
import all TopologyByExample.Forcing.PartitionTight.Tail

/-!
# Guides at a successor stage

If the iterand at a stage keeps guides, then a generic set which works for the submodel at this
stage extends to a generic set for the next stage which works for the submodel and covers the values
of a given table.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight CanjarIteration
open LaverHitting.Successor (stage steps)
open RandomGuess (Table Proj Has IsLast join join_isGeneric exists_realize exists_active mem_quot
  quot_table exists_eval exists_last sub_extend TableR tableR_iff)
open PartitionPromise (Widths Guide NameOver Interprets KeepsAt KeepsGuides)

variable {M : CTM.{u}} {κ γ : ZFSet.{u}} {S : CSIterSpec M κ} {hγ : γ ∈ κ}
  {hs : insert γ γ ∈ insert κ κ} {K H : Set ZFSet.{u}} {b v : ℕ → ZFSet.{u}}
  {A B Bd D E F Mk N O W Y Λ e p x θ : ZFSet.{u}}

/-- The forcing `Q` keeps guides for the particular submodel `N`. -/
def KeepsFor {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (A W N : ZFSet.{u}) :
    Prop :=
  ∀ b v : ℕ → ZFSet.{u}, Guide V N A W b v →
    ∀ p ∈ Q.P, p ∈ N → ∀ i ∈ ZFSet.omega.{u}, ∀ Y ∈ N, NameOver Q A W i Y → ∀ Ψ ∈ N,
      Interprets Q A Y p Ψ → (∀ n X, ZFSet.pair (b n) X ∈ Ψ → X ⊆ v n) →
        ∃ q, Q.Le q p ∧ ∀ G : Set ZFSet.{u}, IsGeneric Q G → q ∈ G → KeepsAt Q A W N b v Y G

/-- The forcing `Q` keeps guides for all submodels which contain the parameter `ζ`. -/
def KeepsWith {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (A W ζ : ZFSet.{u}) :
    Prop :=
  ∀ θ N, Model V θ N → ζ ∈ N → KeepsFor Q A W N

theorem keepsGuides_iff {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} :
    KeepsGuides Q A W ↔ ∃ ζ ∈ V, KeepsWith Q A W ζ := Iff.rfl

/-- The property of a generic set to work for the submodel, by a formula. -/
private def WorksF (𝒟 𝒵 N Y T C ω B₂ G : ZFSet.{u}) : Prop :=
  (∀ D ∈ 𝒟, ∃ r ∈ G, r ∈ N ∧ ∃ t ∈ Y, ZFSet.pair r t ∈ D) ∧
    ∀ Z ∈ 𝒵, ∃ m ∈ ω, ∀ w ∈ G, ∀ t ∈ T, ∀ X ∈ C, ZFSet.pair m (ZFSet.pair t X) ∈ B₂ →
      ZFSet.pair w (ZFSet.pair t X) ∉ Z

private theorem pure_worksF : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    WorksF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8)) := by
  unfold WorksF
  pure_terms

/-- Some set of conditions consists of conditions which force that the generic set works, and meets
all generic sets which work. -/
theorem exists_works_set {P : ForcingPoset M.carrier} (hW : Widths M.carrier A B Mk W)
    (hN : N ∈ M.carrier) (g : Guide M.carrier N A W b v) :
    ∃ X ∈ M.carrier, (∀ s ∈ X, s ∈ P.P) ∧ (∀ s ∈ X, ∀ s', P.Le s' s → s' ∈ X) ∧
      ∀ G, IsGeneric P G → (Works P A B W N b v G ↔ ∃ s ∈ G, s ∈ X) := by
  obtain ⟨O, Y, Bd, hC⟩ := exists_codes hW g
  have hO := hC.widths_mem
  have hY := hC.path_mem
  have hBd := hC.bad_mem
  have hT := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hP := P.P_mem
  have hL := P.le_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hTB := prod_mem hT hB
  let 𝒟 := ZFSet.sep (fun D ↦ DenseR (finSeqs A) P.P P.le D) N
  let 𝒵 := ZFSet.sep (fun Z ↦ ∃ J ∈ O, TableR P.P P.le (finSeqs A) B J Z) N
  let B₂ := ZFSet.pairSep (fun m x ↦ x ∈ Bd ∧ ∃ t ∈ finSeqs A, ∃ X ∈ B, x = ZFSet.pair t X ∧
    m ⊆ dom t) ZFSet.omega (ZFSet.prod (finSeqs A) B)
  have h𝒟 : 𝒟 ∈ M.carrier := sep_mem_of_definable (by unfold DenseR; zfdef) hN
  have h𝒵 : 𝒵 ∈ M.carrier := sep_mem_of_definable (by unfold TableR; zfdef) hN
  have hB₂ : B₂ ∈ M.carrier := pairSep_mem (by zfdef) hω hTB
  have hB₂m {n m : ℕ} {X : ZFSet.{u}} : ZFSet.pair (zfNat m) (ZFSet.pair (b n) X) ∈ B₂ ↔
      m ≤ n ∧ X ∈ B ∧ ¬ X ⊆ v n := by
    constructor
    · intro h
      obtain ⟨m', -, x, -, he, h1, t, -, X', -, rfl, h2⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, he₁⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨hX, n', h3, h4⟩ := (hC.bad _ _).mp h1
      have h5 := g.length n
      rw [h3, g.length] at h5
      rw [g.length] at h2
      exact ⟨zfNat_subset_iff.mp h2, hX, zfNat_injective h5 ▸ h4⟩
    · rintro ⟨h1, hX, h2⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega m, _,
        ZFSet.pair_mem_prod.mpr ⟨g.seq n, hX⟩, rfl, (hC.bad _ _).mpr ⟨hX, n, rfl, h2⟩, _,
        g.seq n, X, hX, rfl, by rw [g.length]; exact zfNat_subset_iff.mpr h1⟩
  let o := P.one
  let ν : ℕ → ZFSet.{u} := fun
    | 0 => check o 𝒟
    | 1 => check o 𝒵
    | 2 => check o N
    | 3 => check o Y
    | 4 => check o (finSeqs A)
    | 5 => check o B
    | 6 => check o ZFSet.omega
    | 7 => check o B₂
    | _ => gDot P.P o
  have hν (i : ℕ) : ν i ∈ M.carrier := by
    have hc {x : ZFSet.{u}} (hx : x ∈ M.carrier) := check_mem P.one_mem hx
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [hc h𝒟, hc h𝒵, hc hN, hc hY, hc hT, hc hB, hc hω, hc hB₂, gDot_mem P]
  have hνn (i : ℕ) : IsName P.P (ν i) := by
    have hc (x : ZFSet.{u}) := isName_check P.one_mem_P x
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [hc _, hc _, hc _, hc _, hc _, hc _, hc _, hc _, isName_gDot P.one_mem_P]
  obtain ⟨X, hX, hXP, hXd, h⟩ := RandomGuess.exists_forced_set (P := P) pure_worksF hν hνn
  refine ⟨X, hX, hXP, hXd, fun G hG ↦ Iff.trans ?_ (h G hG)⟩
  have hc (x : ZFSet.{u}) : val G (check o x) = x := val_check hG.one_mem x
  have hGm {x : ZFSet.{u}} : x ∈ genericSet P G ↔ x ∈ G := mem_genericSet hG.subset
  change _ ↔ WorksF (val G (check o 𝒟)) (val G (check o 𝒵)) (val G (check o N))
    (val G (check o Y)) (val G (check o (finSeqs A))) (val G (check o B))
    (val G (check o ZFSet.omega)) (val G (check o B₂)) (val G (gDot P.P o))
  rw [hc, hc, hc, hc, hc, hc, hc, hc, val_gDot hG.toIsFilter]
  constructor
  · intro hw
    refine ⟨fun D hD ↦ ?_, fun Z hZ ↦ ?_⟩
    · obtain ⟨hD, hd⟩ := ZFSet.mem_sep.mp hD
      obtain ⟨n, r, hr, hrN, h1⟩ := hw.meets D hD hd
      exact ⟨r, hGm.mpr hr, hrN, _, (hC.path _).mpr ⟨n, rfl⟩, h1⟩
    · obtain ⟨hZ, J, hJ, ht⟩ := ZFSet.mem_sep.mp hZ
      obtain ⟨j, rfl⟩ := (hC.widths _).mp hJ
      obtain ⟨m, hm⟩ := hw.covers Z hZ _ (zfNat_mem_omega j) (tableR_iff.mp ht)
      refine ⟨_, zfNat_mem_omega m, fun w hw t _ X _ hx hX ↦ ?_⟩
      obtain ⟨m', -, x', -, he', h1, t', -, X', -, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨-, he₁⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨-, n, rfl, -⟩ := (hC.bad _ _).mp h1
      obtain ⟨h2, -, h3⟩ := hB₂m.mp hx
      exact h3 (hm n h2 w (hGm.mp hw) X hX)
  · rintro ⟨h1, h2⟩
    constructor
    · intro D hD hd
      obtain ⟨r, hr, hrN, t, ht, h3⟩ := h1 D (ZFSet.mem_sep.mpr ⟨hD, hd⟩)
      obtain ⟨n, rfl⟩ := (hC.path _).mp ht
      exact ⟨n, r, hGm.mp hr, hrN, h3⟩
    · intro Z hZ j hj ht
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨m, hm, h3⟩ := h2 Z (ZFSet.mem_sep.mpr
        ⟨hZ, _, (hC.widths _).mpr ⟨j, rfl⟩, tableR_iff.mpr ht⟩)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      refine ⟨m, fun n hn w hw X hX ↦ ?_⟩
      by_contra hc
      have hXB := (ht.mem hX).2.2
      exact h3 w (hGm.mpr hw) _ (g.seq n) X hXB (hB₂m.mpr ⟨hn, hXB, hc⟩) hX

section Join

/-- The table for the last iterand belongs to the extension of the submodel. -/
theorem quot_in {V : Set ZFSet.{u}} [TransitiveModel V] {N₁ Q I C J : ZFSet.{u}}
    {P : ForcingPoset M.carrier} (m₁ : Model V θ N₁) (hQ : Q ∈ N₁) (hPP : P.P ∈ N₁) (hI : I ∈ N₁)
    (hC : C ∈ N₁) (hΛ : Λ ∈ N₁) (hD : D ∈ N₁) (ht : Table P I C J D) :
    RandomGuess.quot Q I C Λ D ∈ N₁ := by
  have h4 := Model.prod_mem m₁ hI hC
  have h5 := Model.prod_mem m₁ hQ h4
  have hne : ∃ a, a ∈ N₁ := ⟨_, hQ⟩
  have heq : RandomGuess.quot Q I C Λ D = ZFSet.sep (fun z ↦ ∃ y ∈ Q, ∃ x ∈ ZFSet.prod I C,
      z = ZFSet.pair y x ∧ ∃ s ∈ P.P, ZFSet.pair y s ∈ Λ ∧ ZFSet.pair s x ∈ D)
        (ZFSet.prod Q (ZFSet.prod I C)) := by
    ext z
    unfold RandomGuess.quot
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨y, hy, x, hx, rfl, s, h7, h8⟩
      exact ⟨y, hy, x, hx, rfl, s, (ZFSet.pair_mem_prod.mp (ht.sub h8)).1, h7, h8⟩
    · rintro ⟨y, hy, x, hx, rfl, s, -, h7, h8⟩
      exact ⟨y, hy, x, hx, rfl, s, h7, h8⟩
  rw [heq]
  exact sep_mem_model m₁ h5 (by bdef hne)

variable (C : Ctx S hs A B Mk W θ N b v) (hγN : γ ∈ N) (hK : IsGeneric (stage S hγ) K)
  (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H) (hΛN : Λ ∈ N) (hΛ : IsLast S hγ hs Λ)

include C hK hH hΛN hΛ

/-- Values of tables for the last iterand are values of tables in the joint generic set. -/
theorem covered_of_quot {J : ZFSet.{u}} (hD : Table (P S hs) (finSeqs A) B J D) {n : ℕ}
    {r X : ZFSet.{u}} (hr : r ∈ H) (hXv : X ⊆ v n) (hX : ZFSet.pair r (ZFSet.pair (b n) X) ∈
      RandomGuess.quot ((csIterStageQ M S hγ).eval hK).P (finSeqs A) B (val K Λ) D)
    {w X' : ZFSet.{u}} (hw : w ∈ join S hs K H) (hX' : ZFSet.pair w (ZFSet.pair (b n) X') ∈ D) :
    X' ⊆ v n := by
  have hG := join_isGeneric hK hH hΛ (C.model.trans hΛN)
  obtain ⟨s, h1, h2, rfl, h3⟩ := (mem_quot hK hΛ hD).mp hX
  exact val_unique hG hD hw hX' ⟨(hD.mem h3).1, h2, fun _ ↦ hr⟩ h3 ▸ hXv

include hγN in
/-- **The joint generic set works** if the generic set for the last iterand keeps the guide. -/
theorem works_join (he : IsNGenericIn M.carrier (stage S hγ) N e) (heK : e ∈ K)
    (m₁ : Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K))
    (hQ : Has (genericSubmodel (stage S hγ) N K) ((csIterStageQ M S hγ).eval hK))
    {Y' : ZFSet.{u}} (hkeep : KeepsAt ((csIterStageQ M S hγ).eval hK) A W
      (genericSubmodel (stage S hγ) N K) b v Y' H) :
    Works (P S hs) A B W N b v (join S hs K H) := by
  let Q := (csIterStageQ M S hγ).eval hK
  let N₁ := genericSubmodel (stage S hγ) N K
  have hm := C.model
  have Cγ := C.stage (ZFSet.mem_insert_of_mem κ hγ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hγN
  have h0 : (stage S hγ).one ∈ N := nat_in hm hγN 0
  have up {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ N₁ := sub_extend hm h0 hK.one_mem hK hx
  have hG := join_isGeneric hK hH hΛ (hm.trans hΛN)
  have hΛ₁ : val K Λ ∈ N₁ := (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨Λ, hΛN, hΛ.name, rfl⟩
  have hne : ∃ a, a ∈ N₁ := ⟨_, hΛ₁⟩
  have hS := up C.params.seqs
  have hB := up C.params.values
  have hP := up C.has.carrier
  have hL := up C.has.order
  have hSM := hm.trans C.params.seqs
  have hBM := hm.trans C.params.values
  constructor
  · intro D hD hd
    have hD₁ := up hD
    let D₁ := ZFSet.sep (fun z ↦ ∃ y ∈ Q.P, ∃ t ∈ finSeqs A, z = ZFSet.pair y t ∧
      ∃ r ∈ (P S hs).P, ZFSet.pair y r ∈ val K Λ ∧ ∃ d ∈ (P S hs).P,
        ZFSet.pair r d ∈ (P S hs).le ∧ ZFSet.pair d t ∈ D) (ZFSet.prod Q.P (finSeqs A))
    have hQc := hQ.carrier
    have hD₁N : D₁ ∈ N₁ := sep_mem_model m₁ (Model.prod_mem m₁ hQc hS) (by bdef hne)
    obtain ⟨n, y, hy, hyN, hyn⟩ := hkeep.meets D₁ hD₁N ZFSet.sep_subset fun y hy t ht ↦ by
      obtain ⟨H', hH', hyH⟩ := exists_generic (M.extend _ hK) Q hy
      have hG' := join_isGeneric hK hH' hΛ (hm.trans hΛN)
      obtain ⟨r₁, h1, hd₁, h2, -, rfl⟩ := exists_realize hs hK hK.one_mem hy
      have hr₁ : r₁ ∈ join S hs K H' := ⟨h1, h2, fun _ ↦ hyH⟩
      have hle := definable_le (P S hs)
      have hDM := hm.trans hD
      have hPM := (P S hs).P_mem
      have htM := trans hSM ht
      obtain ⟨r, hr, ⟨d, hdP, hrd, t', ht', htt, hdt⟩, hrr⟩ := hG'.meets_definable_denseBelow hr₁
        (Q := fun r ↦ ∃ d ∈ (P S hs).P, (P S hs).Le r d ∧ ∃ t' ∈ finSeqs A, t ⊆ t' ∧
          ZFSet.pair d t' ∈ D) (by zfdef [hle]) fun c hc _ ↦ by
          obtain ⟨d, hdP, t', ht', h3, h4, h5⟩ := hd c hc t ht
          exact ⟨d, hdP, h3, d, hdP, (P S hs).le_refl d hdP, t', ht', h4, h5⟩
      obtain ⟨h3, h4⟩ := eval_le hrr (ZFSet.mem_insert _ _) hd₁ hK hr.2.1
      exact ⟨_, h4.mem_left, t', ht', h4, htt, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨h4.mem_left, ht'⟩, _, h4.mem_left, t', ht', rfl, r, hr.1,
          (hΛ.mem_iff hK).mpr ⟨hr.1, h3, hr.2.1, rfl⟩, d, hdP, hrd, hdt⟩⟩
    obtain ⟨-, y', -, t, -, he', r, hr, h1, d, hdP, h2, h3⟩ := ZFSet.mem_sep.mp hyn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    have hbN := up (C.guide.inN n)
    obtain ⟨d, hdN, hd⟩ := m₁.pick (sep_mem_model m₁ hP (R := fun d ↦
      ZFSet.pair d (b n) ∈ D ∧ ∃ r ∈ (P S hs).P, ZFSet.pair y r ∈ val K Λ ∧
        ZFSet.pair r d ∈ (P S hs).le) (by bdef hne)) ⟨d, ZFSet.mem_sep.mpr ⟨hdP, h3, r, hr, h1, h2⟩⟩
    obtain ⟨hdP, h3, r, hr, h1, h2⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨-, -, hrK, rfl⟩ := (hΛ.mem_iff hK).mp h1
    refine ⟨n, d, hG.upward (⟨hr, hrK, fun _ ↦ hy⟩ : r ∈ join S hs K H) hdP h2, ?_, h3⟩
    obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff _ hK.one_mem).mp hdN
    exact genericSubmodel_val_mem_ground M _ hm.mem hm.regular hm.omega Cγ.power hm.elem
      Cγ.has.carrier Cγ.has.order h0 C.has.carrier hτ hn he hK heK hdP
  · intro Z hZ j hj hZt
    have ht := quot_table hK hΛ hZt (hm.trans hZ) hBM hSM
    obtain ⟨m, h⟩ := hkeep.covers _ (quot_in m₁ hQ.carrier hP hS hB hΛ₁ (up hZ) hZt) j hj
      (Tab.nameOver ht)
    refine ⟨m, fun n hn w hw X hX ↦ ?_⟩
    obtain ⟨r, hr, -, X', h1, h2⟩ := h n hn
    exact covered_of_quot C hK hH hΛN hΛ hZt hr h1 h2 hw hX

end Join

end TopologyByExample.Forcing.FanIteration
