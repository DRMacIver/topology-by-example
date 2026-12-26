/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels3.Reading
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# The ultrafilter of a stage belongs to the submodels

The formula for the iterands speaks about all sets of a transitive model. We show that it has the
same meaning if the quantifiers are restricted to a large transitive set `T` in the model. Then it
is a bounded formula, so an elementary submodel which contains the iterand, the set `T` and what is
read from the generic filter contains an ultrafilter of the required kind and a code of the
conditions.

* `Full`: sets which contain all subsets of their members;
* `Full.isUltra_full`, `Full.isTab_full`, `Full.treatsAll_full`, `Full.isOrder_full`: the
  restricted quantifiers;
* `StageSetup.IsTreating.exists_mem`: the ultrafilter in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {A D K O Q R SS T U V at' rq ht e g α δ θ fam lab ind mis hit x y z : ZFSet.{u}}

/-- The set `T` is transitive and closed under subsets, pairs, products and unions. -/
structure Full (N : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : T ∈ N
  /-- The set is transitive. -/
  trans : ∀ x ∈ T, ∀ y ∈ x, y ∈ T
  /-- Subsets of members are members. -/
  subset : ∀ x ∈ T, ∀ y ∈ N, y ⊆ x → y ∈ T
  /-- Pairs of members are members. -/
  pair : ∀ x ∈ T, ∀ y ∈ T, ZFSet.pair x y ∈ T
  /-- Products of members are members. -/
  prod : ∀ x ∈ T, ∀ y ∈ T, ZFSet.prod x y ∈ T
  /-- Unions of members are members. -/
  sUnion : ∀ x ∈ T, ZFSet.sUnion x ∈ T

namespace Full

variable (h : Full N T)
include h

omit [TransitiveModel N] in
theorem of_pair (hz : z ∈ T) (hx : ZFSet.pair x y ∈ z) : x ∈ T ∧ y ∈ T := by
  have h1 := h.trans _ hz _ hx
  have h2 : ({x, y} : ZFSet.{u}) ∈ T := h.trans _ h1 _ (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨h.trans _ h2 _ (ZFSet.mem_pair.mpr (.inl rfl)),
    h.trans _ h2 _ (ZFSet.mem_pair.mpr (.inr rfl))⟩

omit [TransitiveModel N] in
theorem of_triple (hQ : Q ∈ T) (hx : ZFSet.pair (ZFSet.pair x z) δ ∈ Q) :
    x ∈ T ∧ z ∈ T ∧ δ ∈ T := by
  obtain ⟨h1, h2⟩ := h.of_pair hQ hx
  have h3 : ({ZFSet.pair x z} : ZFSet.{u}) ∈ T :=
    h.trans _ (h.pair _ h1 _ h1) _ (ZFSet.mem_pair.mpr (.inl rfl))
  obtain ⟨h4, h5⟩ := h.of_pair h3 (ZFSet.mem_singleton.mpr rfl)
  exact ⟨h4, h5, h2⟩

theorem isUltra_full (hω : ZFSet.omega ∈ T) :
    IsUltra N ZFSet.omega D ↔ IsUltra {x | x ∈ T} ZFSet.omega D := by
  have hN {C : ZFSet.{u}} (hC : C ∈ T) : C ∈ N := TransitiveModel.trans h.mem hC
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    exact ⟨h1, h2, fun A hA C hC ↦ h3 A hA C (hN hC), fun A hA ↦ h4 A (hN hA)⟩
  · rintro ⟨h1, h2, h3, h4⟩
    exact ⟨h1, h2, fun A hA C hC hCω ↦ h3 A hA C (h.subset _ hω C hC hCω) hCω,
      fun A hA hAω ↦ h4 A (h.subset _ hω A hA hAω) hAω⟩

theorem conRaw_full (hω : ZFSet.omega ∈ T) (hP : powersetIn N ZFSet.omega ∈ T) :
    ConRaw N ZFSet.omega A R ↔ ConRaw {x | x ∈ T} ZFSet.omega A R := by
  constructor
  · rintro ⟨D, hD, h1, h2⟩
    exact ⟨D, h.subset _ hP D hD ((isUltra_iff hD).mp h1).2, (h.isUltra_full hω).mp h1, h2⟩
  · rintro ⟨D, hD, h1, h2⟩
    exact ⟨D, TransitiveModel.trans h.mem hD, (h.isUltra_full hω).mpr h1, h2⟩

theorem isSafeStep_full (hω : ZFSet.omega ∈ T) (hP : powersetIn N ZFSet.omega ∈ T) (hQ : Q ∈ T)
    (hSS : SS ∈ T) (hht : ∀ q S, ZFSet.pair q S ∈ ht → S ∈ SS) :
    IsSafeStep N SS ZFSet.omega A Q at' rq ht δ ↔
      IsSafeStep {x | x ∈ T} SS ZFSet.omega A Q at' rq ht δ := by
  have hN {C : ZFSet.{u}} (hC : C ∈ T) : C ∈ N := TransitiveModel.trans h.mem hC
  constructor
  · intro h1 F hF y₁ hy₁ y₂ hy₂ h2 h3 h4 h5 h6
    exact (h.conRaw_full hω hP).mp
      (h1 F (hN hF) y₁ (hN hy₁) y₂ (hN hy₂) h2 h3 h4 h5 ((h.conRaw_full hω hP).mpr h6))
  · intro h1 F hF y₁ hy₁ y₂ hy₂ h2 h3 h4 h5 h6
    have h7 : y₁ ⊆ SS := fun S hS ↦ (h3 S hS).1
    have h8 : y₂ ⊆ SS := fun S hS ↦ (h5 S hS).elim (h7 ·) fun ⟨d, _, h⟩ ↦ hht d S h
    exact (h.conRaw_full hω hP).mpr (h1 F (h.subset _ hQ F hF fun d hd ↦ (h2 d hd).1) y₁
      (h.subset _ hSS y₁ hy₁ h7) y₂ (h.subset _ hSS y₂ hy₂ h8) h2 h3 h4 h5
        ((h.conRaw_full hω hP).mp h6))

theorem treatsAll_full (hω : ZFSet.omega ∈ T) (hP : powersetIn N ZFSet.omega ∈ T) (hQ : Q ∈ T)
    (hSS : SS ∈ T) (hht : ∀ q S, ZFSet.pair q S ∈ ht → S ∈ SS) :
    TreatsAll N O SS ZFSet.omega A Q at' rq ht D ↔
      TreatsAll {x | x ∈ T} O SS ZFSet.omega A Q at' rq ht D :=
  forall₂_congr fun _ _ ↦ imp_congr (h.isSafeStep_full hω hP hQ hSS hht) Iff.rfl

theorem isTriple_full {q : ZFSet.{u}} (hx : x ∈ T) (hz : z ∈ T) :
    IsTriple N q x z δ ↔ IsTriple {x | x ∈ T} q x z δ := by
  have hN {C : ZFSet.{u}} (hC : C ∈ T) : C ∈ N := TransitiveModel.trans h.mem hC
  exact ⟨fun ⟨v, _, h1, h2⟩ ↦ ⟨v, h1 ▸ h.pair _ hx _ hz, h1, h2⟩,
    fun ⟨v, hv, h1⟩ ↦ ⟨v, hN hv, h1⟩⟩

theorem isTab_full (hO : O ∈ T) (hSS : SS ∈ T) (hfam : fam ∈ T) (hlab : lab ∈ T) (hind : ind ∈ T)
    (hQ : Q ∈ T) (hat : at' ∈ T) (hrq : rq ∈ T) (hht : ht ∈ T) {w fw : ZFSet.{u}} :
    IsTab N O SS w fw U V fam lab ind mis hit Q at' rq ht ↔
      IsTab {x | x ∈ T} O SS w fw U V fam lab ind mis hit Q at' rq ht := by
  have hN {C : ZFSet.{u}} (hC : C ∈ T) : C ∈ N := TransitiveModel.trans h.mem hC
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨fun x hx z hz ↦ h1 x (hN hx) z (hN hz), fun q hq δ hδ ↦
      (h2 q (hN hq) δ (hN hδ)).trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩),
      fun q hq x hx z hz δ hδ ht' S hS ↦ (h3 q hq x (hN hx) z (hN hz) δ (hN hδ)
        ((h.isTriple_full hx hz).mpr ht') S (hN hS)).trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩),
      fun q hq x hx z hz δ hδ ht' S hS ↦ h4 q hq x (hN hx) z (hN hz) δ (hN hδ)
        ((h.isTriple_full hx hz).mpr ht') S (hN hS), fun q hq S hS ↦ h5 q (hN hq) S (hN hS)⟩
    · rintro ⟨x, -, z, -, h6, h7, h8⟩
      have hx := (h.of_pair hfam h7).1
      have hz := h.trans _ hlab _ h8
      exact ⟨x, hx, z, hz, (h.isTriple_full hx hz).mp h6, h7, h8⟩
    · rintro ⟨x, hx, z, hz, h6, h7⟩
      exact ⟨x, hN hx, z, hN hz, (h.isTriple_full hx hz).mpr h6, h7⟩
    · exact fun ⟨H, _, h6, h7⟩ ↦ ⟨H, (h.of_pair hind h6).1, h6, h7⟩
    · exact fun ⟨H, hH, h6⟩ ↦ ⟨H, hN hH, h6⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨fun x _ z _ δ hδ ↦ ⟨fun h6 ↦ ?_, fun h6 ↦ ?_⟩, fun q _ δ _ ↦ ⟨fun h6 ↦ ?_, ?_⟩,
      fun q hq x hx z hz δ _ ht' S _ ↦ ?_, fun q hq x hx z hz δ _ ht' S _ ↦ ?_, fun q _ S _ h6 ↦
        h5 q (h.of_pair hht h6).1 S (h.of_pair hht h6).2 h6⟩
    · obtain ⟨h7, h8, -⟩ := h.of_triple hQ h6
      exact (h1 x h7 z h8 δ hδ).mp h6
    · exact (h1 x (h.of_pair hfam h6.1).1 z (h.trans _ hlab _ h6.2) δ hδ).mpr h6
    · obtain ⟨h7, h8⟩ := h.of_pair hat h6
      obtain ⟨h9, x, hx, z, hz, h10, h11⟩ := (h2 q h7 δ h8).mp h6
      exact ⟨h9, x, hN hx, z, hN hz, (h.isTriple_full hx hz).mpr h10, h11⟩
    · rintro ⟨h9, x, hx', z, hz', h10, h11, h12⟩
      have hx := (h.of_pair hfam h11).1
      have hz := h.trans _ hlab _ h12
      have hδ := h.trans _ hO _ h9
      have hq : q ∈ T := (isTriple_iff hx' hz').mp h10 ▸ h.pair _ (h.pair _ hx _ hz) _ hδ
      exact (h2 q hq δ hδ).mpr ⟨h9, x, hx, z, hz, (h.isTriple_full hx hz).mp h10, h11, h12⟩
    · obtain ⟨h7, h8, h9⟩ := h.of_triple hQ ((isTriple_iff hx hz).mp ht' ▸ hq)
      refine ⟨fun h6 ↦ ?_, fun h6 ↦ ?_⟩
      · obtain ⟨h10, H, hH, h11⟩ := (h3 q hq x h7 z h8 δ h9 ((h.isTriple_full h7 h8).mp ht') S
          (h.of_pair hrq h6).2).mp h6
        exact ⟨h10, H, hN hH, h11⟩
      · obtain ⟨h10, H, -, h11, h12⟩ := h6
        exact (h3 q hq x h7 z h8 δ h9 ((h.isTriple_full h7 h8).mp ht') S
          (h.trans _ hSS _ h10)).mpr ⟨h10, H, (h.of_pair hind h11).1, h11, h12⟩
    · obtain ⟨h7, h8, h9⟩ := h.of_triple hQ ((isTriple_iff hx hz).mp ht' ▸ hq)
      exact ⟨fun h6 ↦ (h4 q hq x h7 z h8 δ h9 ((h.isTriple_full h7 h8).mp ht') S
        (h.of_pair hht h6).2).mp h6, fun h6 ↦ (h4 q hq x h7 z h8 δ h9
          ((h.isTriple_full h7 h8).mp ht') S (h.trans _ hSS _ h6.1)).mpr h6⟩

theorem isOrder_full {w fw : ZFSet.{u}} (hfw : fw ∈ T) (hD : D ∈ T) :
    IsOrder N O w fw D e R ↔ IsOrder {x | x ∈ T} O w fw D e R := by
  have hN {C : ZFSet.{u}} (hC : C ∈ T) : C ∈ N := TransitiveModel.trans h.mem hC
  refine and_congr_left fun _ ↦ forall₂_congr fun x _ ↦ exists_congr fun ξ ↦
    and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ exists_congr fun A ↦
      and_congr_right fun hA ↦ ⟨fun ⟨v, _, h1, h2⟩ ↦ ⟨v, h1 ▸ h.pair _ (h.trans _ hfw _ ht) _
        (h.trans _ hD _ hA), h1, h2⟩, fun ⟨v, hv, h1⟩ ↦ ⟨v, hN hv, h1⟩⟩

end Full

/-! ### Formulas -/

/-- Prove that a predicate with restricted quantifiers is given by a bounded formula. -/
local macro "restricted" "[" h:term,* "]" : tactic => do
  let alts ← h.getElems.mapM fun h ↦ `(tactic| with_reducible exact $h)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (try simp only [Set.mem_ofPred_eq]; repeat' first | ($user:tactic) | (bounded; done) |
    ((try beta_reduce); first
      | with_reducible refine Bounded.bex _ ?_
      | with_reducible refine Bounded.ball _ ?_
      | with_reducible refine PureDelta0.and ?_ ?_
      | with_reducible refine PureDelta0.or ?_ ?_
      | with_reducible refine PureDelta0.iff ?_ ?_
      | with_reducible refine PureDelta0.not ?_
      | with_reducible refine PureDelta0.imp ?_ ?_)))

private theorem isUltra_def (T w D : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsUltra {x | x ∈ ρ T} (ρ w) (ρ D)) := by
  unfold IsUltra
  restricted []

private theorem conRaw_def (T w B R : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ConRaw {x | x ∈ ρ T} (ρ w) (ρ B) (ρ R)) := by
  unfold ConRaw MeetRaw
  restricted [isUltra_def ..]

private theorem isSafeStep_def (T SS w B Q at' rq ht δ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsSafeStep {x | x ∈ ρ T} (ρ SS) (ρ w) (ρ B) (ρ Q) (ρ at') (ρ rq) (ρ ht) (ρ δ)) := by
  unfold IsSafeStep
  restricted [conRaw_def ..]

private theorem treatsAll_def (T O SS w B Q at' rq ht D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ TreatsAll {x | x ∈ ρ T} (ρ O) (ρ SS) (ρ w) (ρ B) (ρ Q)
      (ρ at') (ρ rq) (ρ ht) (ρ D)) := by
  unfold TreatsAll MeetRaw
  refine Bounded.ball O (.imp (isSafeStep_def (T + 1) (SS + 1) (w + 1) (B + 1) (Q + 1) (at' + 1)
    (rq + 1) (ht + 1) 0) ?_)
  bounded

private theorem isOrder_def (T O w fw D e R : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsOrder {x | x ∈ ρ T} (ρ O) (ρ w) (ρ fw) (ρ D) (ρ e) (ρ R)) := by
  unfold IsOrder
  restricted []

private theorem isTab_def (T O SS w fw U V fam lab ind mis hit Q at' rq ht : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsTab {x | x ∈ ρ T} (ρ O) (ρ SS) (ρ w) (ρ fw) (ρ U) (ρ V)
      (ρ fam) (ρ lab) (ρ ind) (ρ mis) (ρ hit) (ρ Q) (ρ at') (ρ rq) (ρ ht)) := by
  unfold IsTab IsTriple ReqRaw HitsRaw StemRaw
  restricted []

/-! ### The ultrafilter -/

/-- Only the parts of the tables for proposals in `Q'` and requirements in `SS` matter, if all
proposals with a place are in `Q'`. -/
theorem TreatsAll.restrict {T : Set ZFSet.{u}} {w Q' : ZFSet.{u}} (hQ : Q' ⊆ Q)
    (hat : ∀ q δ, ZFSet.pair q δ ∈ at' → q ∈ Q' ∧ δ ∈ O)
    (hht : ∀ q S, ZFSet.pair q S ∈ ht → S ∈ SS) (h : TreatsAll T O SS w A Q at' rq ht D) :
    TreatsAll T O SS w A Q' (at' ∩ ZFSet.prod Q' O) (rq ∩ ZFSet.prod Q' SS)
      (ht ∩ ZFSet.prod Q' SS) D := by
  have h1 {q S X Y : ZFSet.{u}} (hq : q ∈ Q') (hS : S ∈ Y) (h : ZFSet.pair q S ∈ X) :
      ZFSet.pair q S ∈ X ∩ ZFSet.prod Q' Y :=
    ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hq, hS⟩⟩
  have h2 {q X Y : ZFSet.{u}} (hq : q ∈ X ∩ Y) : q ∈ X := (ZFSet.mem_inter.mp hq).1
  intro δ hδ hs q hq hqδ h3 S hS h4
  refine h δ hδ (fun F hF y₁ hy₁ y₂ hy₂ h5 h6 h7 h8 ↦ ?_) q (hQ hq) (h2 hqδ)
    (fun S hS h9 ↦ h3 S hS (h1 hq hS h9)) S hS (h2 h4)
  have hF' {d : ZFSet.{u}} (hd : d ∈ F) : d ∈ Q' := (hat d δ (h5 d hd).2).1
  refine hs F hF y₁ hy₁ y₂ hy₂ (fun d hd ↦ ⟨hF' hd, h1 (hF' hd) hδ (h5 d hd).2⟩) (fun S hS ↦ ?_)
    (fun S hS d hd h9 ↦ h7 S hS d hd (h2 h9)) fun S hS ↦ ?_
  · obtain ⟨h9, h10⟩ := h6 S hS
    refine ⟨h9, h10.imp ?_ ?_⟩
    · rintro ⟨ξ, hξ, d, -, h11, h12⟩
      obtain ⟨hd, hξO⟩ := hat d ξ h11
      exact ⟨ξ, hξ, d, hd, h1 hd hξO h11, h12.imp (h1 hd h9) (h1 hd h9)⟩
    · exact fun ⟨d, hd, h11⟩ ↦ ⟨d, hd, h1 (hF' hd) h9 h11⟩
  · exact (h8 S hS).imp_right fun ⟨d, hd, h9⟩ ↦ ⟨d, hd, h1 (hF' hd) (hht d S h9) h9⟩

theorem IsTab.restrict {T : Set ZFSet.{u}} {w fw Q' : ZFSet.{u}} (hQ : Q' ⊆ Q)
    (hQ' : ∀ x z δ, δ ∈ O → ZFSet.pair x δ ∈ fam → z ∈ lab → ZFSet.pair (ZFSet.pair x z) δ ∈ Q')
    (hat : ∀ q δ, ZFSet.pair q δ ∈ at' → q ∈ Q' ∧ δ ∈ O)
    (h : IsTab T O SS w fw U V fam lab ind mis hit Q at' rq ht) :
    IsTab T O SS w fw U V fam lab ind mis hit Q' (at' ∩ ZFSet.prod Q' O) (rq ∩ ZFSet.prod Q' SS)
      (ht ∩ ZFSet.prod Q' SS) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  refine ⟨fun x hx z hz δ hδ ↦ ⟨fun h ↦ (h1 x hx z hz δ hδ).mp (hQ h), fun h ↦
    hQ' x z δ hδ h.1 h.2⟩, fun q hq δ hδ ↦ ?_, fun q hq x hx z hz δ hδ ht' S hS ↦ ?_,
    fun q hq x hx z hz δ hδ ht' S hS ↦ ?_,
      fun q hq S hS h6 ↦ h5 q hq S hS (ZFSet.mem_inter.mp h6).1⟩
  · rw [ZFSet.mem_inter, ZFSet.pair_mem_prod, and_iff_left_of_imp (hat q δ), h2 q hq δ hδ]
  · rw [ZFSet.mem_inter, ZFSet.pair_mem_prod, h3 q (hQ hq) x hx z hz δ hδ ht' S hS]
    tauto
  · rw [ZFSet.mem_inter, ZFSet.pair_mem_prod, h4 q (hQ hq) x hx z hz δ hδ ht' S hS]
    tauto

namespace StageSetup

variable {M : CTM.{u}} {S : StageSetup M}

/-- **The ultrafilter of a stage belongs to the submodels.** If an elementary submodel contains the
iterand, what is read from the generic filter and a large set `T`, then it contains an ultrafilter
which treats all proposals at the good places, and a code for the conditions. -/
theorem IsTreating.exists_mem (h : S.IsTreating N g α R) (hMN : M.carrier ⊆ N)
    (hK : Model N θ K) (hT : Full N T) (hTK : T ∈ K) (hOT : aleph1In M.carrier ∈ T)
    (hωT : ZFSet.omega ∈ T) (hfT : fins ZFSet.omega ∈ T) (hPT : powersetIn N ZFSet.omega ∈ T)
    (hST : powersetIn N (fins ZFSet.omega) ∈ T) (hlT : S.lab ∈ T) (hiT : S.ind ∈ T)
    (hOK : aleph1In M.carrier ∈ K) (hfK : fins ZFSet.omega ∈ K)
    (hSK : powersetIn N (fins ZFSet.omega) ∈ K) (hIK : items (aleph1In M.carrier) ∈ K)
    (hlK : S.lab ∈ K) (hiK : S.ind ∈ K) (hmK : S.mis ∈ K) (hRK : R ∈ K)
    (hread : ∀ fam ∈ N, ∀ hit ∈ N, ∀ B ∈ N, S.IsReading N g α fam hit B →
      (fam ∈ K ∧ fam ∈ T) ∧ hit ∈ K ∧ B ∈ K) :
    ∃ fam ∈ K, ∃ hit ∈ K, ∃ B ∈ K, S.IsReading N g α fam hit B ∧ ∃ D ∈ K, IsUltrafilterIn N D ∧
      B ⊆ D ∧ (∀ δ ∈ aleph1In M.carrier, (S.data fam hit).GoodAtPlace B δ →
        (S.data fam hit).TreatedBy D δ) ∧
      ∃ e ∈ K, IsOrder N (aleph1In M.carrier) ZFSet.omega (fins ZFSet.omega) D e R := by
  obtain ⟨fam, hfam, hit, hhit, B, hB, h, SS, hSS, hSm, Q, hQ, at', hat, rq, hrq, ht, hht, hTab, D,
    hDN, hD, hBD, hDt, e, he, hord⟩ := h
  obtain ⟨⟨hfamK, hfamT⟩, hhitK, hBK⟩ := hread fam hfam hit hhit B hB h
  have hd := h.data_in hMN hfam hhit
  obtain ⟨hBs, hcof, -⟩ := h.base hB
  obtain rfl : SS = powersetIn N (fins ZFSet.omega) := ZFSet.ext fun X ↦ by
    rw [mem_powersetIn (fins_mem omega_mem)]
    exact ⟨fun h ↦ ⟨trans hSS h, (hSm X (trans hSS h)).mp h⟩, fun h ↦ (hSm X h.1).mpr h.2⟩
  -- the actual sets belong to `T`
  have hT1 := (isTab_iff hd hQ hat hrq hht).mp hTab
  let W := ZFSet.prod (ZFSet.prod (ZFSet.sUnion (ZFSet.sUnion fam)) S.lab) (aleph1In M.carrier)
  have hWT : W ∈ T := hT.prod _ (hT.prod _ (hT.sUnion _ (hT.sUnion _ hfamT)) _ hlT) _ hOT
  have hQ1 : Q ∩ W ⊆ Q := fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  have hQ2 (x z δ : ZFSet.{u}) (hδ : δ ∈ aleph1In M.carrier) (hx : ZFSet.pair x δ ∈ fam)
      (hz : z ∈ S.lab) : ZFSet.pair (ZFSet.pair x z) δ ∈ Q ∩ W :=
    ZFSet.mem_inter.mpr ⟨(hT1.prop_iff hδ).mpr ⟨hx, hz⟩, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(GuessData.mem_field hx).1, hz⟩, hδ⟩⟩
  have hQ3 (q δ : ZFSet.{u}) (h : ZFSet.pair q δ ∈ at') :
      q ∈ Q ∩ W ∧ δ ∈ aleph1In M.carrier := by
    obtain ⟨hδ, x, z, rfl, hx, hz⟩ := hT1.place_iff.mp h
    exact ⟨hQ2 x z δ hδ hx hz, hδ⟩
  have hinter {X Y : ZFSet.{u}} (hX : X ∈ N) (hY : Y ∈ T) : X ∩ Y ∈ T :=
    hT.subset _ hY _ (inter_mem hX (trans hT.mem hY)) fun _ hx ↦ (ZFSet.mem_inter.mp hx).2
  have hQT : Q ∩ W ∈ T := hinter hQ hWT
  have hatT := hinter hat (hT.prod _ hQT _ hOT)
  have hrqT := hinter hrq (hT.prod _ hQT _ hST)
  have hhtT := hinter hht (hT.prod _ hQT _ hST)
  have hDT := hT.subset _ hPT _ hDN ((isUltra_iff hDN).mp hD).2
  have heT : e ∈ T := hT.subset _ (hT.prod _ hOT _ (hT.prod _ hfT _ hDT)) _ he fun x hx ↦ by
    obtain ⟨ξ, hξ, t, ht, A, hA, _, -, rfl, rfl⟩ := hord.1 x hx
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨ht, hA⟩⟩
  -- the bounded statement
  obtain ⟨x, hxK, -, Q', hQ', at'', hat', rq', hrq', ht', hht', D', hD', e', he', hx', h1, h2, h3,
    h4, h5⟩ := hK.witness hTK (P := fun x ↦ ∃ Q ∈ T, ∃ at' ∈ T, ∃ rq ∈ T, ∃ ht ∈ T, ∃ D ∈ T,
      ∃ e ∈ T,
      x = ZFSet.pair Q (ZFSet.pair at' (ZFSet.pair rq (ZFSet.pair ht (ZFSet.pair D e)))) ∧
      IsTab {x | x ∈ T} (aleph1In M.carrier) (powersetIn N (fins ZFSet.omega)) ZFSet.omega
        (fins ZFSet.omega) (ZFSet.sUnion (ZFSet.sUnion (items (aleph1In M.carrier))))
          (ZFSet.sUnion (ZFSet.sUnion S.ind)) fam S.lab S.ind S.mis hit Q at' rq ht ∧
      IsUltra {x | x ∈ T} ZFSet.omega D ∧ (∀ A ∈ B, A ∈ D) ∧
      TreatsAll {x | x ∈ T} (aleph1In M.carrier) (powersetIn N (fins ZFSet.omega)) ZFSet.omega B Q
        at' rq ht D ∧
      IsOrder {x | x ∈ T} (aleph1In M.carrier) ZFSet.omega (fins ZFSet.omega) D e R)
    (R := fun ρ ↦ ∃ Q ∈ ρ 1, ∃ at' ∈ ρ 1, ∃ rq ∈ ρ 1, ∃ ht ∈ ρ 1, ∃ D ∈ ρ 1, ∃ e ∈ ρ 1,
      ρ 0 = ZFSet.pair Q (ZFSet.pair at' (ZFSet.pair rq (ZFSet.pair ht (ZFSet.pair D e)))) ∧
      IsTab {x | x ∈ ρ 1} (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) Q
        at' rq ht ∧ IsUltra {x | x ∈ ρ 1} (ρ 4) D ∧ (∀ A ∈ ρ 13, A ∈ D) ∧
      TreatsAll {x | x ∈ ρ 1} (ρ 2) (ρ 3) (ρ 4) (ρ 13) Q at' rq ht D ∧
      IsOrder {x | x ∈ ρ 1} (ρ 2) (ρ 4) (ρ 5) D e (ρ 14))
    (Bounded.bex 1 (Bounded.bex 2 (Bounded.bex 3 (Bounded.bex 4 (Bounded.bex 5 (Bounded.bex 6
      (.and (by bounded) (.and (isTab_def 7 8 9 10 11 12 13 14 15 16 17 18 5 4 3 2)
        (.and (isUltra_def 7 10 1) (.and (by bounded) (.and (treatsAll_def 7 8 9 10 19 5 4 3 2 1)
          (isOrder_def 7 8 10 11 1 0 20))))))))))))
    [T, aleph1In M.carrier, powersetIn N (fins ZFSet.omega), ZFSet.omega, fins ZFSet.omega,
      ZFSet.sUnion (ZFSet.sUnion (items (aleph1In M.carrier))), ZFSet.sUnion (ZFSet.sUnion S.ind),
      fam, S.lab, S.ind, S.mis, hit, B, R]
    (by simp [hTK, hOK, hSK, hK.omega_mem hTK, hfK, hK.sUnion_mem (hK.sUnion_mem hIK),
      hK.sUnion_mem (hK.sUnion_mem hiK), hfamK, hlK, hiK, hmK, hhitK, hBK, hRK])
    (fun _ _ ↦ Iff.rfl)
    ⟨_, hT.pair _ hQT _ (hT.pair _ hatT _ (hT.pair _ hrqT _ (hT.pair _ hhtT _
      (hT.pair _ hDT _ heT)))), _, hQT, _, hatT, _, hrqT, _, hhtT, D, hDT, e, heT, rfl,
      (hT.isTab_full hOT hST hfamT hlT hiT hQT hatT hrqT hhtT).mp
        (hTab.restrict hQ1 hQ2 hQ3),
      (hT.isUltra_full hωT).mp hD, hBD,
      (hT.treatsAll_full hωT hPT hQT hST fun q S hS ↦
        (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp hS).2).2).mp (hDt.restrict hQ1 hQ3
          hT1.hits_mem), (hT.isOrder_full hfT hDT).mp hord⟩
  subst hx'
  have hu := hK.unpair (hK.unpair (hK.unpair (hK.unpair (hK.unpair hxK).2).2).2).2
  have hN {x : ZFSet.{u}} (hx : x ∈ T) : x ∈ N := trans hT.mem hx
  have hT' := (isTab_iff hd (hN hQ') (hN hat') (hN hrq') (hN hht')).mp
    ((hT.isTab_full hOT hST hfamT hlT hiT hQ' hat' hrq' hht').mpr h1)
  have hDt' := (hT.treatsAll_full hωT hPT hQ' hST hT'.hits_mem).mpr h4
  have hD'' := ((isUltra_iff (hN hD')).mp ((hT.isUltra_full hωT).mpr h2)).1
  exact ⟨fam, hfamK, hit, hhitK, B, hBK, h, D', hu.1, hD'', fun A hA ↦ h3 A hA, fun δ hδ hgood ↦
    hT'.treatedBy hd hD'' (fun k hk ↦ h3 _ (hcof k hk)) hδ (hDt' δ hδ
      ((isSafeStep_iff hB hBs hcof hT'.hits_mem).mpr (hT'.isSafe hd hBs hδ hgood))), e', hu.2,
        (hT.isOrder_full hfT hD').mpr h5⟩

end StageSetup

end TopologyByExample.GoodnessModels
