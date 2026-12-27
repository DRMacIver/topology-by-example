/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.Submodels.BoundedSeparation
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Forcing with wide trees

The conditions are the wide trees, ordered by inclusion. We show that this forcing is reflecting,
hence proper, and that it preserves Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D E K N S T U a p q s t x θ : ZFSet.{u}}
  {k m n : ℕ}

/-- The set of wide trees. -/
def wideP (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (IsWide V) (powersetIn V full.{u})

/-- The order of the forcing is inclusion. -/
def wideLe (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep (fun S T ↦ S ⊆ T) (wideP V) (wideP V)

/-- The conditions are the wide trees. -/
theorem mem_wideP : T ∈ wideP V ↔ IsWide V T :=
  ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨(mem_powersetIn full_mem).mpr ⟨h.mem, h.sub⟩, h⟩⟩

/-- The set of wide trees belongs to the model. -/
theorem wideP_mem : wideP V ∈ V :=
  sep_mem_of_definable definable_isWide (powersetIn_mem full_mem)

/-- The members of the order relation. -/
theorem pair_mem_wideLe : ZFSet.pair S T ∈ wideLe V ↔ IsWide V S ∧ IsWide V T ∧ S ⊆ T := by
  constructor
  · intro h
    obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨mem_wideP.mp h₁, mem_wideP.mp h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr
      ⟨_, mem_wideP.mpr h₁, _, mem_wideP.mpr h₂, rfl, h⟩

/-- The forcing with wide trees. -/
def widePoset (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V where
  P := wideP V
  le := wideLe V
  one := full.{u}
  P_mem := wideP_mem
  le_mem := pairSep_mem (by zfdef) wideP_mem wideP_mem
  one_mem := full_mem
  one_mem_P := mem_wideP.mpr isWide_full
  le_subset := by
    intro z hz
    obtain ⟨_, h₁, _, h₂, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  le_refl := fun _ h ↦ pair_mem_wideLe.mpr ⟨mem_wideP.mp h, mem_wideP.mp h, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h k ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_wideLe.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_wideLe.mp k
    exact pair_mem_wideLe.mpr ⟨hp, hr, fun _ h ↦ h₂ (h₁ h)⟩
  le_one := fun _ h ↦ pair_mem_wideLe.mpr ⟨mem_wideP.mp h, isWide_full, (mem_wideP.mp h).sub⟩

/-- The order of the forcing is inclusion between wide trees. -/
theorem widePoset_le : (widePoset V).Le S T ↔ IsWide V S ∧ IsWide V T ∧ S ⊆ T := pair_mem_wideLe

/-- The conditions of the forcing are the wide trees. -/
theorem widePoset_mem : T ∈ (widePoset V).P ↔ IsWide V T := mem_wideP

/-- The nodes of a wide tree in a submodel belong to the submodel. -/
theorem node_mem (hm : Model V θ N) (hT : IsWide V T) (hTN : T ∈ N) (ht : t ∈ T) : t ∈ N :=
  elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hTN
    (isCountableIn_of_subset hT.mem (finSeqs_mem_of_mem omega_mem)
      (fun _ h ↦ hT.seq h) isCountableIn_finSeqs_omega) ht

/-- The cones of a wide tree in a submodel belong to the submodel. -/
theorem cone_mem_model (hm : Model V θ N) (hT : IsWide V T) (hTN : T ∈ N) (ht : t ∈ T) :
    subtreeAt T t ∈ N :=
  elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hTN
    ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)) [t]
    (by simpa using node_mem hm hT hTN ht) fun _ _ ↦ Iff.rfl

/-- The function `f` lists different immediate successors of `t` in `U`, with indices in `k`. -/
def Lists (U k w t f : ZFSet.{u}) : Prop :=
  (∀ i ∈ k, ∃ v ∈ U, ZFSet.pair i v ∈ f ∧ t ⊆ v ∧
    ∃ d ∈ w, ∃ d' ∈ w, d' = insert d d ∧ dom t = d ∧ dom v = d') ∧
  ∀ i ∈ k, ∀ j ∈ k, ∀ v ∈ U, ZFSet.pair i v ∈ f → ZFSet.pair j v ∈ f → i = j

theorem lists_iff (hT : IsWide V T) (ht : t ∈ T) :
    (∃ f ∈ finSeqs natSeqs.{u}, Lists T (zfNat k) ZFSet.omega t f) ↔ Splits k T t := by
  have hωV (n : ℕ) : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have hs := succs_mem hT.mem (trans hT.mem ht)
  have hd := finSeqs_dom_mem_omega (hT.seq ht)
  rw [← inj_succs_iff (hωV k) (size_zfNat k) hT ht]
  constructor
  · rintro ⟨f, hf, h₁, h₂⟩
    have hfV : f ∈ V := trans (finSeqs_mem_of_mem (finSeqs_mem_of_mem omega_mem)) hf
    let g := ZFSet.pairSep (fun i v ↦ ZFSet.pair i v ∈ f) (zfNat k) (succs T t)
    have hkV := hωV k
    have hg : g ∈ V := pairSep_mem (by zfdef) hkV hs
    have hgi {i v} : ZFSet.pair i v ∈ g ↔ i ∈ zfNat k ∧ v ∈ succs T t ∧ ZFSet.pair i v ∈ f := by
      constructor
      · intro h
        obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨h₁, h₂, h⟩
      · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
    refine ⟨g, hg, ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩, fun i hi j hj v hv hiv hjv ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · obtain ⟨v, hv, hiv, htv, d, -, d', -, rfl, hd₁, hd₂⟩ := h₁ i hi
      refine ⟨v, hgi.mpr ⟨hi, ZFSet.mem_sep.mpr ⟨hv, htv, by rw [hd₂, hd₁]⟩, hiv⟩, fun y hy ↦ ?_⟩
      obtain ⟨_, -, hfF⟩ := mem_finSeqs.mp hf
      exact (isFunction_of_isFunc hfF).2 _ _ _ (hgi.mp hy).2.2 hiv
    · exact h₂ i hi j hj v (ZFSet.mem_sep.mp hv).1 (hgi.mp hiv).2.2 (hgi.mp hjv).2.2
  · rintro ⟨f, -, hf, hfi⟩
    refine ⟨f, mem_finSeqs.mpr ⟨_, zfNat_mem_omega k, ⟨fun z hz ↦ ?_, hf.2⟩⟩, fun i hi ↦ ?_,
      fun i hi j hj v _ hiv hjv ↦ hfi i hi j hj v (ZFSet.pair_mem_prod.mp (hf.1 hiv)).2 hiv hjv⟩
    · obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hT.seq (ZFSet.mem_sep.mp hv).1⟩
    · obtain ⟨v, hv, -⟩ := hf.2 i hi
      obtain ⟨hvT, htv, hdv⟩ := ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hf.1 hv)).2
      exact ⟨v, hvT, hv, htv, _, hd, _, ZFSet.omega_succ hd, rfl, rfl, hdv⟩

theorem pureDelta0_lists (U k w t f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Lists (ρ U) (ρ k) (ρ w) (ρ t) (ρ f)) :=
  ((PureDelta0.ball k (PureDelta0.bex (U + 1) ((PureDelta0.pair_mem 1 0 (f + 2)).and
    ((PureDelta0.subset (t + 2) 0).and (PureDelta0.bex (w + 2) (PureDelta0.bex (w + 3)
      ((PureDelta0.isSucc 1 0).and ((pureDelta0_dom_eq (t + 4) 1).and
        (pureDelta0_dom_eq 2 0))))))))).and
    (PureDelta0.ball k (PureDelta0.ball (k + 1) (PureDelta0.ball (U + 2)
      ((PureDelta0.pair_mem 2 0 (f + 3)).imp ((PureDelta0.pair_mem 1 0 (f + 3)).imp
        (PureDelta0.eq 2 1))))))).of_iff fun _ ↦ Iff.rfl

/-- The part of `U` above `t` belongs to `D`. -/
def ConeIn (U D t : ZFSet.{u}) : Prop :=
  ∃ c ∈ D, (∀ x ∈ c, x ∈ U ∧ (x ⊆ t ∨ t ⊆ x)) ∧ ∀ x ∈ U, (x ⊆ t ∨ t ⊆ x) → x ∈ c

private theorem coneIn_iff : ConeIn U D t ↔ subtreeAt U t ∈ D := by
  constructor
  · rintro ⟨c, hc, h₁, h₂⟩
    obtain rfl : c = subtreeAt U t := ZFSet.ext fun x ↦
      ⟨fun h ↦ mem_subtreeAt.mpr (h₁ x h), fun h ↦
        h₂ x (mem_subtreeAt.mp h).1 (mem_subtreeAt.mp h).2⟩
    exact hc
  · exact fun h ↦ ⟨_, h, fun x hx ↦ mem_subtreeAt.mp hx, fun x hx h' ↦ mem_subtreeAt.mpr ⟨hx, h'⟩⟩

private theorem pureDelta0_coneIn (U D t : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ConeIn (ρ U) (ρ D) (ρ t)) :=
  (PureDelta0.bex D ((PureDelta0.ball 0 ((PureDelta0.mem 0 (U + 2)).and
    ((PureDelta0.subset 0 (t + 2)).or (PureDelta0.subset (t + 2) 0)))).and
      (PureDelta0.ball (U + 1) (((PureDelta0.subset 0 (t + 2)).or
        (PureDelta0.subset (t + 2) 0)).imp (PureDelta0.mem 0 1))))).of_iff fun _ ↦ Iff.rfl

/-- Being a reduction, as a bounded relation. -/
def Red (U D T m k F w : ZFSet.{u}) : Prop :=
  U ⊆ T ∧ (∀ t ∈ T, (∀ i ∈ dom t, i ∈ m) → t ∈ U) ∧
    (∀ t ∈ U, (∀ i ∈ m, i ∈ dom t) → ∃ f ∈ F, Lists U k w t f) ∧
    ∃ h ∈ w, ∀ t ∈ U, (∀ i ∈ h, i ∈ dom t) → ConeIn U D t

private theorem pureDelta0_red : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Red (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)) :=
  ((PureDelta0.subset 0 2).and ((PureDelta0.ball 2 ((PureDelta0.ball_dom 0
    (PureDelta0.mem 0 5)).imp (PureDelta0.mem 0 1))).and ((PureDelta0.ball 0
      ((PureDelta0.ball 4 (PureDelta0.mem_dom 0 1)).imp (PureDelta0.bex 6
        (pureDelta0_lists 2 6 8 1 0)))).and (PureDelta0.bex 6 (PureDelta0.ball 1
          ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).imp (pureDelta0_coneIn 2 3 0)))))
    )).of_iff fun _ ↦ Iff.rfl

theorem red_iff (hT : IsWide V T) (hU : IsWide V U) :
    Red U D T (zfNat m) (zfNat k) (finSeqs natSeqs.{u}) ZFSet.omega ↔ ∃ h,
    Reduced V D T m k U h := by
  have hlow {U t} (hU : IsWide V U) (ht : t ∈ U) (n : ℕ) : (∀ i ∈ zfNat.{u} n, i ∈ dom t) ↔
    n ≤ lh t := le_lh (n := n) (hU.seq ht)
  have hhigh {t} (ht : t ∈ T) : (∀ i ∈ dom t, i ∈ zfNat m) ↔ lh t ≤ m := by
    rw [dom_eq (hT.seq ht)]
    exact zfNat_subset_iff
  constructor
  · rintro ⟨h₁, h₂, h₃, e, he, h₄⟩
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    exact ⟨e, hU, h₁, fun t ht h ↦ h₂ t ht ((hhigh ht).mpr h),
      fun t ht h ↦ (lists_iff hU ht).mp (h₃ t ht ((hlow hU ht m).mpr h)),
      fun t ht h ↦ coneIn_iff.mp (h₄ t ht ((hlow hU ht e).mpr h))⟩
  · rintro ⟨h, hR⟩
    exact ⟨hR.sub, fun t ht h ↦ hR.low t ht ((hhigh ht).mp h),
      fun t ht h ↦ (lists_iff hU ht).mpr (hR.thick t ht ((hlow hU ht m).mp h)), _,
      zfNat_mem_omega h, fun t ht h' ↦ coneIn_iff.mpr (hR.hit t ht ((hlow hU ht h).mp h'))⟩

/-- Reductions can be found inside submodels. -/
theorem exists_reduced_model (hm : Model V θ N) (hPN : (widePoset V).P ∈ N) (hDN : D ∈ N)
    (hTN : T ∈ N) (hT : IsWide V T) (h : ∃ U h, Reduced V D T m k U h) :
    ∃ U ∈ N, ∃ h, Reduced V D T m k U h := by
  have hωN : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hω (n : ℕ) : zfNat.{u} n ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hPN⟩ (zfNat_mem_omega n)
  have hF : finSeqs natSeqs.{u} ∈ N :=
    elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2
      (elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 hωN hωN) hωN
  have hS : ZFSet.sep (fun U ↦ Red U D T (zfNat m) (zfNat k) (finSeqs natSeqs.{u}) ZFSet.omega)
      (widePoset V).P ∈ N :=
    elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hPN pureDelta0_red
      [D, T, zfNat m, zfNat k, finSeqs natSeqs.{u}, ZFSet.omega] (by simp [hDN, hTN, hω, hF, hωN])
      fun _ _ ↦ Iff.rfl
  obtain ⟨U, e, hU⟩ := h
  obtain ⟨U', hUN, hU'⟩ := hm.pick hS
    ⟨U, ZFSet.mem_sep.mpr ⟨widePoset_mem.mpr hU.wide, (red_iff hT hU.wide).mpr ⟨e, hU⟩⟩⟩
  obtain ⟨hw, h⟩ := ZFSet.mem_sep.mp hU'
  exact ⟨U', hUN, (red_iff hT (widePoset_mem.mp hw)).mp h⟩

/-- **Fusion in a submodel.** If each requirement can be met at a finite level by trees of the
submodel, then one wide tree meets all of them by finite sets of trees of the submodel. -/
theorem exists_model_fusion (hm : Model V θ N) (hpN : p ∈ N) (hp : IsWide V p) (hD : D ∈ V)
    (hstep : ∀ (n : ℕ), ∀ T ∈ N, IsWide V T → T ⊆ p → ∀ m k, 1 ≤ k →
      (∀ t ∈ T, m ≤ lh t → Splits (2 * k) T t) →
      ∃ U ∈ N, ∃ h, Reduced V (sectionOf D (zfNat n)) T m k U h) :
    ∃ q, (widePoset V).Le q p ∧ ∃ A ∈ V, A ⊆ D ∧ (∀ n a, ZFSet.pair n a ∈ A → a ∈ N) ∧
      ∀ n : ℕ, {a | ZFSet.pair (zfNat n) a ∈ A}.Finite ∧ ∀ r, (widePoset V).Le r q →
        ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ (widePoset V).Compat r a := by
  have hw := definable_isWide (V := V)
  have hpV := hp.mem
  let K := ZFSet.sep (fun T ↦ IsWide V T ∧ T ⊆ p) N
  have hK : K ∈ V := sep_mem_of_definable (by zfdef [hw]) hm.elem.1
  have hKi {T} : T ∈ K ↔ T ∈ N ∧ IsWide V T ∧ T ⊆ p := ZFSet.mem_sep
  obtain ⟨q, hq, hqp, A, hA, hAD, hAK, h⟩ := exists_fusion hK (fun T hT ↦ (hKi.mp hT).2.1) hD
    (fun n T hT m k hk hth ↦ by
      obtain ⟨hTN, hT, hTp⟩ := hKi.mp hT
      obtain ⟨U, hUN, h, hU⟩ := hstep n T hTN hT hTp m k hk hth
      exact ⟨U, hKi.mpr ⟨hUN, hU.wide, fun _ h ↦ hTp (hU.sub h)⟩, h, hU⟩)
    (hKi.mpr ⟨hpN, hp, fun _ h ↦ h⟩)
  have hcone n a (h : ZFSet.pair n a ∈ A) : a ∈ N ∧ IsWide V a := by
    obtain ⟨U, hU, t, ht, rfl⟩ := hAK n a h
    obtain ⟨hUN, hU, -⟩ := hKi.mp hU
    exact ⟨cone_mem_model hm hU hUN ht, hU.cone ht⟩
  refine ⟨q, widePoset_le.mpr ⟨hq, hp, hqp⟩, A, hA, hAD, fun n a h ↦ (hcone n a h).1,
    fun n ↦ ⟨(h n).1, fun r hr ↦ ?_⟩⟩
  obtain ⟨hr, -, hrq⟩ := widePoset_le.mp hr
  obtain ⟨a, ha, r', hr', h₁, h₂⟩ := (h n).2 r hr hrq
  exact ⟨a, ha, r', widePoset_mem.mpr hr', widePoset_le.mpr ⟨hr', hr, h₁⟩,
    widePoset_le.mpr ⟨hr', (hcone _ a ha).2, h₂⟩⟩

/-- Forcing with wide trees is reflecting. -/
theorem widePoset_reflecting (V : Set ZFSet.{u}) [TransitiveModel V] :
    Reflecting V (widePoset V) := by
  intro θ N hm hPN hLN D hD hDN hDP hopen hdense p hpN hp
  refine exists_model_fusion hm hpN (widePoset_mem.mp hp) hD fun n T hTN hT _ m k hk hth ↦ ?_
  refine exists_reduced_model hm hPN (hDN n) hTN hT
    (exists_reduced (hm.trans (hDN n)) hT hk hth fun S hS hST l ↦ ?_)
  obtain ⟨a, ha, haS⟩ := hdense n S (widePoset_mem.mpr hS)
  obtain ⟨haw, -, haS⟩ := widePoset_le.mp haS
  obtain ⟨t, ht, h⟩ := good_of_mem haw (D := sectionOf D (zfNat n)) (fun _ h ↦ hST (haS h))
    (fun b hb hba ↦ mem_sectionOf.mpr (hopen _ a b ha (widePoset_le.mpr ⟨hb, haw, hba⟩))) k l
  exact ⟨t, haS ht, h⟩

/-- Forcing with wide trees is proper. -/
theorem widePoset_isProper (V : Set ZFSet.{u}) [TransitiveModel V] : IsProperIn V (widePoset V) :=
  (widePoset_reflecting V).isProper

/-- The good nodes for the trees forcing `x` into the set named by `E`. -/
private def GoodAt (V : Set ZFSet.{u}) (E x T k s : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, IsWide V U ∧ U ⊆ T ∧ s ∈ U ∧ (∀ t ∈ U, t ⊆ s ∨ s ⊆ t) ∧
    (∀ t ∈ U, s ⊆ t → HasInjectionIn V k (succs U t)) ∧
    ∃ h ∈ ZFSet.omega.{u}, ∀ t ∈ U, h ⊆ dom t → ZFSet.pair (subtreeAt U t) x ∈ E

/-- The trees forcing `x` into the set named by `E`. -/
private def at_ (V : Set ZFSet.{u}) [TransitiveModel V] (E x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ZFSet.pair a x ∈ E) (widePoset V).P

private theorem goodAt_iff : GoodAt V E x T (zfNat k) s ↔ Good V (at_ V E x) T k s := by
  have hkV : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  constructor
  · rintro ⟨U, -, hU, h₁, h₂, h₃, h₄, h, hh, h₅⟩
    obtain ⟨h, rfl⟩ := mem_omega_iff.mp hh
    exact ⟨U, h, hU, h₁, h₂, h₃, fun t ht hst ↦ (inj_succs_iff hkV (size_zfNat k) hU ht).mp
      (h₄ t ht hst), fun t ht hl ↦ ZFSet.mem_sep.mpr ⟨widePoset_mem.mpr (hU.cone ht),
        h₅ t ht ((le_lh (hU.seq ht)).mpr hl)⟩⟩
  · rintro ⟨U, h, hU, h₁, h₂, h₃, h₄, h₅⟩
    exact ⟨U, hU.mem, hU, h₁, h₂, h₃, fun t ht hst ↦ (inj_succs_iff hkV (size_zfNat k) hU ht).mpr
      (h₄ t ht hst), _, zfNat_mem_omega h, fun t ht hl ↦
        (ZFSet.mem_sep.mp (h₅ t ht ((le_lh (hU.seq ht)).mp hl))).2⟩

/-- The node `x` settles which nodes of `T` are good. -/
private def Settled (V : Set ZFSet.{u}) (E S T k x : ZFSet.{u}) : Prop :=
  ∀ t ∈ T, GoodAt V E x T k t ∨ ∀ y ∈ S, x ⊆ y → ¬ GoodAt V E y T k t

private theorem exists_settled_level {Q : ForcingPoset V} (hS : S ∈ V)
    (hST : IsBinarySouslinTreeIn V S) (hE : Marks Q p S E) (hT : IsWide V T) (k : ℕ) :
    ∃ γ ∈ aleph1In V, ∀ x ∈ S, γ ⊆ dom x → Settled V E S T (zfNat k) x := by
  have hTm := hT.mem
  have hkV : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  have hd : Definable2 V fun t x ↦ GoodAt V E x T (zfNat k) t := by
    have hEm := hE.mem
    have hw := definable_isWide (V := V)
    have hi := definable_hasInjectionIn (V := V)
    unfold GoodAt
    zfdef [hw, hi, DefTerm.succs (.var _) (.var _), DefTerm.subtreeAt (.var _) (.var _)]
  have hup {x y t} (hy : y ∈ S) (hxy : x ⊆ y) (h : GoodAt V E x T (zfNat k) t) :
      GoodAt V E y T (zfNat k) t := by
    obtain ⟨U, hUm, hU, h₁, h₂, h₃, h₄, h, hh, h₅⟩ := h
    exact ⟨U, hUm, hU, h₁, h₂, h₃, h₄, h, hh, fun t ht hl ↦ hE.up _ _ _ hy (h₅ t ht hl) hxy⟩
  refine hST.exists_level hS (by unfold Settled; zfdef [hd]) (fun y _ z hz hyz h t ht ↦ ?_)
    fun x hx ↦ ?_
  · exact (h t ht).imp (hup hz hyz) fun h w hw hzw ↦ h w hw fun _ hx ↦ hzw (hyz hx)
  · obtain ⟨y, hy, hxy, h⟩ := hST.exists_settling hS hTm
      (isCountableIn_of_subset hTm (finSeqs_mem_of_mem omega_mem) (fun _ h ↦ hT.seq h)
        isCountableIn_finSeqs_omega) hd (fun t _ y _ z hz hyz h ↦ hup hz hyz h) hx
    exact ⟨y, hy, hxy, h⟩

/-- A named dense upward closed set can be decided on a whole level by a wide tree. -/
theorem widePoset_exists_bounded (M : CTM.{u}) (hS : S ∈ M.carrier)
    (hST : IsBinarySouslinTreeIn M.carrier S) (hE : Marks (widePoset M.carrier) p S E)
    (hp : p ∈ (widePoset M.carrier).P) :
    ∃ q, (widePoset M.carrier).Le q p ∧ ∃ γ ∈ aleph1In M.carrier,
      Bounded (widePoset M.carrier) S E q γ := by
  have hP := (widePoset M.carrier).P_mem
  have hEm := hE.mem
  have hpV : p ∈ M.carrier := trans hP hp
  have h1M := aleph1In_mem (M := M.carrier)
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList M hS hST
  obtain ⟨A, hA, hcA⟩ := code_sections (V := M.carrier)
    (domains := [(widePoset M.carrier).P, ZFSet.omega]) h1M
    (by simp [hP, omega_mem (M := M.carrier)])
    (R := fun ν ↦ ∀ x ∈ S, ν 0 ⊆ dom x → Settled M.carrier E S (ν 1) (ν 2) x) (by
      have hw := definable_isWide (V := M.carrier)
      have hi := definable_hasInjectionIn (V := M.carrier)
      unfold Settled GoodAt
      zfdef [hw, hi, DefTerm.succs (.var _) (.var _), DefTerm.subtreeAt (.var _) (.var _)])
  obtain ⟨B, hB, hcB⟩ := code_sections (V := M.carrier) (domains := [S]) hP
    (by simp [hS]) (R := fun ν ↦ ZFSet.pair (ν 0) (ν 1) ∈ E) (by zfdef)
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier)
    (xs := [(widePoset M.carrier).P, p, C, A, B]) (by simp [hP, hpV, hC, hA, hB])
  have hPN := hN (widePoset M.carrier).P (by simp)
  have hpN := hN p (by simp)
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm (hN C (by simp))
  replace hcA := hcA θ N hm (hN A (by simp))
  replace hcB := hcB θ N hm (hN B (by simp))
  have hNV := hm.elem.1
  have he := hL.mem
  let D := ZFSet.pairSep (fun i s ↦ ∃ x ∈ S, ZFSet.pair i x ∈ e ∧ ZFSet.pair s x ∈ E)
    ZFSet.omega (widePoset M.carrier).P
  have hD : D ∈ M.carrier := pairSep_mem (by zfdef) omega_mem hP
  have hef := isFunction_of_isFunc hL.func
  have hDi {i : ℕ} {s} : ZFSet.pair (zfNat i) s ∈ D ↔ ZFSet.pair s (apply e (zfNat i)) ∈ E := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, x, -, hx, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact apply_eq_of_mem hef hx ▸ h
    · intro h
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega i, _, (hE.sub _ _ h).1, rfl, _,
        (hE.sub _ _ h).2, pair_apply_mem hef ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i),
        h⟩
  obtain ⟨q, hqp, A', -, hAD, -, hA'⟩ := exists_model_fusion hm hpN (widePoset_mem.mp hp) hD
    (fun i T hTN hT hTp m k hk hth ↦ by
      have hkN : zfNat.{u} k ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
        hm.elem.2.2 ⟨_, hPN⟩ (zfNat_mem_omega k)
      obtain ⟨γ, hγN, hγ⟩ := hm.pick (hcA [T, zfNat k] (.cons ⟨hTN, widePoset_mem.mpr hT⟩
        (.cons ⟨hkN, zfNat_mem_omega k⟩ .nil))) (by
          obtain ⟨γ, hγ, h⟩ := exists_settled_level hS hST hE hT k
          exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨a, haN, haS, hae, hγa⟩ := hL.low γ hγN hγ1 i
      replace hγ : Settled M.carrier E S T (zfNat k) a := hγ a haS hγa
      have hat : at_ M.carrier E a ∈ N := hcB [a] (.cons ⟨haN, haS⟩ .nil)
      obtain ⟨U, hUN, h, hU⟩ := exists_reduced_model hm hPN hat hTN hT
        (exists_reduced (hm.trans hat) hT hk hth fun R hR hRT l ↦ by
          obtain ⟨r, hr, y, hy, hay, hry⟩ := hE.dense R (widePoset_le.mpr
            ⟨hR, widePoset_mem.mp hp, fun _ h ↦ hTp (hRT h)⟩) a haS
          obtain ⟨hrw, -, hrR⟩ := widePoset_le.mp hr
          obtain ⟨t, ht, hl, hg⟩ := good_of_mem (D := at_ M.carrier E y) hrw
            (fun _ h ↦ hRT (hrR h)) (fun b hb hbr ↦ ZFSet.mem_sep.mpr ⟨widePoset_mem.mpr hb,
              hE.down _ _ _ hry (widePoset_le.mpr ⟨hb, hrw, hbr⟩)⟩) k l
          refine ⟨t, hrR ht, hl, goodAt_iff.mp ((hγ t (hRT (hrR ht))).resolve_right fun h ↦ ?_)⟩
          exact h y hy hay (goodAt_iff.mpr hg))
      exact ⟨U, hUN, h, { hU with hit := fun t ht hl ↦ mem_sectionOf.mpr (hDi.mpr (hE.up _ _ _
        (apply_mem_codomain hL.func (zfNat_mem_omega i))
        (ZFSet.mem_sep.mp (hU.hit t ht hl)).2 hae)) }⟩)
  refine ⟨q, hqp, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨a, ha, v, hv, hvs, hva⟩ := (hA' i).2 s hs
  exact ⟨v, hvs, hE.down _ _ _ (hDi.mp (hAD ha)) hva⟩

end TopologyByExample.Forcing.PartitionForcing.Different
