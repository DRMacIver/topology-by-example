/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Reflect
public import TopologyByExample.Forcing.PointKept.Cover
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.MeasuredModel.Largest
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.RandomGuess.Coordinate
import TopologyByExample.Forcing.RandomGuess.Mix
import TopologyByExample.Forcing.RandomGuess.Translate
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.RandomGuess.TotallyProper
import all TopologyByExample.Forcing.LaverHitting.Successor

/-!
# Generic sets which keep a point off the narrow slaloms

Let `G` be a generic set for an iteration, and let `N` be an elementary submodel in the ground
model. Suppose that at an early stage a coded point avoids the narrow slaloms in the extension of
`N`. Then there is another generic set `G'` for the iteration which contains a given condition of
`G`, forces the same prescribed facts at the early stage, and is such that in the last model the
coded point avoids the narrow slaloms in the extension of `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess PointKept Encodable
open ProperIteration (prod_mem_submodel)

/-- For the coded system good submodels are those whose narrow slaloms the point avoids. -/
theorem goodR_coded_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ N : ZFSet.{u}}
    (hm : ArithModel W θ N) {l : ℕ → ℕ} {x : ℕ → Bool}
    (hl : Ar (reals N) fun p : ℕ × ℕ ↦ l p.1 = p.2) :
    GoodR (codedSystem.{u} l x) codedRates N ↔ Covers (reals N) l x := by
  have h𝒩 := hm.arithClosed
  have h1 : selection.{u} l ∈ N := triples_mem_submodel hm (ar_selection h𝒩 hl)
  have h2 : placement.{u} ∈ N := triples_mem_submodel hm (ar_placement h𝒩)
  have h3 : (pointSystem.{u} x).A ∈ N := by
    have : Ar (reals N) fun a : ℕ ↦ ∃ t : List Str, encode t = a := by arith h𝒩
    unfold Ar at this
    have : {a : ℕ | ∃ t : List Str, encode t = a} ∈ reals N := by simpa using this
    exact this
  have h4 : (codedSystem.{u} l x).A ∈ N := by
    have : Ar (reals N) fun a : ℕ ↦ ∃ (m : ℕ) (t : List Str), encode (m, t) = a := by arith h𝒩
    unfold Ar at this
    have : {a : ℕ | ∃ q : ℕ × List Str, encode q = a} ∈ reals N := by simpa using this
    exact this
  rw [← goodR_iff_covers hm (ar_isTest_of h𝒩 hl)]
  exact ⟨goodR_of_translates hm.model translates_placement h2 h3 h4 hm.omega plain_pointSystem,
    goodR_of_translates hm.model translates_selection h1 h4 h3 hm.omega plain_codedSystem⟩

variable {M : CTM.{u}} {κ β₀ z₀ l D W E U θ N : ZFSet.{u}} {S : CSIterSpec M κ}
  {h₀ : β₀ ∈ insert κ κ}

/-- Dense sets in the submodel are met inside the submodel. -/
private theorem generic_works {Q : ForcingPoset M.carrier} {K : Set ZFSet.{u}} {q X : ZFSet.{u}}
    (hm : Model M.carrier θ N) (hQ : Has N Q) (hK : IsGeneric Q K) (hq : q ∈ K)
    (hqN : IsNGenericIn M.carrier Q N q) (hX : X ∈ N) (hd : ∀ r ∈ Q.P, ∃ d ∈ X, Q.Le d r) :
    ∃ p ∈ N, p ∈ K ∧ ∃ d ∈ X, Q.Le p d := by
  have hne : ∃ a, a ∈ N := ⟨_, hX⟩
  have hP := hQ.carrier
  have hl := hQ.order
  let E := ZFSet.sep (fun r ↦ ∃ d ∈ X, ZFSet.pair r d ∈ Q.le) Q.P
  have hE : E ∈ N := sep_mem_model hm hP (by bdef hne)
  obtain ⟨p, hp, hpE⟩ := generic_meets_dense_inter_submodel Q hm.elem.1 (hm.trans hE) hE
    ZFSet.sep_subset (fun r hr ↦ by
      obtain ⟨d, hd, hdr⟩ := hd r hr
      exact ⟨d, ZFSet.mem_sep.mpr ⟨hdr.mem_left, d, hd, Q.le_refl d hdr.mem_left⟩, hdr⟩) hqN hK hq
  obtain ⟨hpE, hpN⟩ := ZFSet.mem_inter.mp hpE
  exact ⟨p, hpN, hp, (ZFSet.mem_sep.mp hpE).2⟩

/-- If the point avoids the narrow slaloms in the extension of the submodel, then the names of
sequences in the submodel avoid the bad tests. -/
private theorem works_of_covers {K : Set ZFSet.{u}} (hK : IsGeneric (P S h₀) K)
    (hm : Model M.carrier θ N) (hPN : Has N (P S h₀))
    (hm' : ArithModel (M.extend _ hK).carrier θ (genericSubmodel (P S h₀) N K))
    (hD : Table (P S h₀) ZFSet.omega ZFSet.omega W D) (hgen : ∃ q ∈ K,
      IsNGenericIn M.carrier (P S h₀) N q) {f : ℕ → ℕ}
    (hle : Ar (reals (genericSubmodel (P S h₀) N K)) fun p : ℕ × ℕ ↦ lenF f p.1 = p.2)
    (hf : ∀ j v : ℕ, (∃ t ∈ K, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔ f j = v)
    (h : Covers (reals (genericSubmodel (P S h₀) N K)) (lenF f) (ptF f)) :
    Works (P S h₀) freeSystem.{u} (BadAt β₀ (badName (P S h₀).P D)) codedRates N K := by
  have h𝒩 := hm'.arithClosed
  have hne := hm'.nonempty
  have hω := hm'.omega
  have hgood := (goodR_coded_iff hm' hle).mpr h
  refine ⟨fun X hX hd ↦ ?_, fun ρ hρ A hA hAt ↦ ?_, fun t _ ht k ↦ ?_⟩
  · obtain ⟨q, hq, hqN⟩ := hgen
    exact generic_works hm hPN hK hq hqN hX hd
  · have hsub : freeSystem.{u}.A ⊆ ZFSet.omega := natSet_subset _
    obtain ⟨a, ha⟩ := exists_values hK hsub (hm.trans hA) hAt
    obtain ⟨Γ, hΓ, hΓK⟩ := exists_genericSet hm hPN hK
    have hAK := sub_extend' hm hPN hK hA
    have hωω := prod_mem_submodel hm'.model hω hω
    let g := ZFSet.sep (fun y ↦ ∃ w ∈ Γ, ZFSet.pair w y ∈ A) (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hgN : g ∈ genericSubmodel (P S h₀) N K := sep_mem_model hm'.model hωω (by bdef hne)
    have hgi {m : ℕ} {y : ZFSet.{u}} : ZFSet.pair (zfNat m) y ∈ g ↔ y = zfNat (a m) := by
      constructor
      · intro hy
        obtain ⟨hy, w, hw, h1⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨y, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp hy).2
        rw [(ha m y).mp ⟨w, hΓK.mp hw, h1⟩]
      · rintro rfl
        obtain ⟨w, hw, h1⟩ := (ha m _).mpr rfl
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
          w, hΓK.mpr hw, h1⟩
    have haA (m : ℕ) : zfNat (a m) ∈ freeSystem.{u}.A ∧
        ZFSet.pair (zfNat m) (zfNat (a m)) ∈ ρ := by
      obtain ⟨w, -, h1⟩ := (ha m _).mpr rfl
      exact ⟨(hAt.mem h1).2.2, hAt.small h1⟩
    have hgf : ZFSet.IsFunc ZFSet.omega freeSystem.{u}.A g := by
      refine ⟨fun y hy ↦ ?_, fun m hm' ↦ ?_⟩
      · obtain ⟨m, hm', b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hy).1
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
        rw [hgi.mp hy]
        exact ZFSet.pair_mem_prod.mpr ⟨hm', (haA m).1⟩
      · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
        exact ⟨_, hgi.mpr rfl, fun b hb ↦ hgi.mp hb⟩
    have hgv (m : ℕ) : apply g (zfNat m) = zfNat (a m) :=
      apply_eq_of_mem (isFunction_of_isFunc hgf) (hgi.mpr rfl)
    have hA' : (codedSystem.{u} (lenF f) (ptF f)).A ∈ genericSubmodel (P S h₀) N K := by
      have : Ar (reals (genericSubmodel (P S h₀) N K)) fun a : ℕ ↦
        ∃ (m : ℕ) (t : List Str), encode (m, t) = a := by arith h𝒩
      unfold Ar at this
      have : {a : ℕ | ∃ q : ℕ × List Str, encode q = a} ∈
        reals (genericSubmodel (P S h₀) N K) := by simpa using this
      exact this
    obtain ⟨k, hk⟩ := hgood.single hm'.model hA' hω hρ hgN hgf fun m ↦ by
      rw [hgv]
      exact (haA m).2
    refine ⟨k, fun m hmk w hw b hwb hbad ↦ hk m hmk ?_⟩
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp (hsub (hAt.mem hwb).2.2)
    rw [hgv, (ha m b).mp ⟨w, hw, hwb⟩, ← systemAt_badName (l := fun _ ↦ 0) (x := fun _ ↦ false) h₀
      (fun _ h ↦ h) hK hD hf]
    exact mem_systemAt_bad.mpr ⟨w, hw, hbad⟩
  · obtain ⟨_, _, -, h1⟩ := ht.dense _ (P S h₀).one_mem_P _ (zfNat_mem_omega 0)
    exact (ZFSet.notMem_empty _ (ht.small h1)).elim

/-- The table of a constant name for the sequence of empty tests. -/
private theorem table_empty {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Table Q grid freeSystem.{u}.A (wide freeSystem.{u}.A (pairs (IsCoded 0)))
      (ZFSet.prod Q.P (triples fun _ m a ↦ encode (m, ([] : List Str)) = a)) := by
  refine ⟨fun z hz ↦ ?_, fun h hx ↦ ?_, fun h h' ↦ ?_, fun {p x a} h ↦ ?_, fun p hp x hx ↦ ?_⟩
  · obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨i, m, a, rfl, rfl⟩ := mem_triples.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, zfNat_mem_natSet.mpr ⟨_, rfl⟩⟩⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨h.mem_left, (ZFSet.pair_mem_prod.mp hx).2⟩
  · obtain ⟨i, m, a, h1, rfl⟩ := mem_triples.mp (ZFSet.pair_mem_prod.mp h).2
    obtain ⟨i', m', a', h2, rfl⟩ := mem_triples.mp (ZFSet.pair_mem_prod.mp h').2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h2
    rw [zfNat_injective (ZFSet.pair_inj.mp h3).2]
  · obtain ⟨i, m, a, h1, rfl⟩ := mem_triples.mp (ZFSet.pair_mem_prod.mp h).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact mem_wide.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _, zfNat_mem_natSet.mpr ⟨_, rfl⟩,
      pair_mem.mpr ⟨[], rfl, 0, by simp, by simp⟩⟩
  · obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨p, _, .refl hp, ZFSet.pair_mem_prod.mpr ⟨hp, triple_mem.mpr rfl⟩⟩

/-- **Generic sets which keep a coded point off the narrow slaloms.** Let the iterands from the
stage `β₀` on have the one-step property for all points. Suppose that at the stage `β₀` the coded
point avoids the narrow slaloms in the extension of a submodel which contains a table for the
lengths. Then there is a generic set with
prescribed conditions such that this holds in the last model. -/
theorem exists_later_generic (hprop : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hz₀ : z₀ ∈ M.carrier) (hl : l ∈ M.carrier) (hS : PointSteps S β₀ z₀ l) (hEM : E ∈ M.carrier)
    (hE : Table (P S h₀) ZFSet.omega ZFSet.omega U E) :
    ∃ z ∈ M.carrier, ∀ {D W θ N p s q₀ : ZFSet.{u}} {G : Set ZFSet.{u}}
      (_ : IsGeneric (P S (ZFSet.mem_insert κ κ)) G)
      (hG₀ : IsGeneric (P S h₀) {t | t ∈ (P S h₀).P ∧ t ∈ G}), Model M.carrier θ N →
      powersetIn M.carrier (P S (ZFSet.mem_insert κ κ)).P ∈ heredCardLtIn M.carrier θ →
      Has N (P S (ZFSet.mem_insert κ κ)) → z ∈ N → p ∈ G → p ∈ N → s ∈ G → s ∈ (P S h₀).P →
      q₀ ∈ G → IsNGenericIn M.carrier (P S h₀) N q₀ → D ∈ M.carrier →
      Table (P S h₀) ZFSet.omega ZFSet.omega W D →
      (∀ t, ∀ m v : ℕ, ZFSet.pair t (ZFSet.pair (zfNat (2 * m)) (zfNat v)) ∈ D ↔
        ZFSet.pair t (ZFSet.pair (zfNat (2 * m)) (zfNat v)) ∈ E) →
      (∀ f : ℕ → ℕ, (∀ j v : ℕ, (∃ t ∈ G, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔
        f j = v) → ArithModel (M.extend _ hG₀).carrier θ
          (genericSubmodel (P S h₀) N {t | t ∈ (P S h₀).P ∧ t ∈ G}) →
        Covers (reals (genericSubmodel (P S h₀) N {t | t ∈ (P S h₀).P ∧ t ∈ G}))
          (lenF f) (ptF f)) →
      ∃ (G' : Set ZFSet.{u}) (hG' : IsGeneric (P S (ZFSet.mem_insert κ κ)) G'), p ∈ G' ∧ s ∈ G' ∧
        ArithModel (M.extend _ hG').carrier θ
          (genericSubmodel (P S (ZFSet.mem_insert κ κ)) N G') ∧
        ∀ f : ℕ → ℕ, (∀ j v : ℕ, (∃ t ∈ G', ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D) ↔
          f j = v) → Covers (reals (genericSubmodel (P S (ZFSet.mem_insert κ κ)) N G'))
            (lenF f) (ptF f) := by
  have hκ := ZFSet.mem_insert κ κ
  have h₀κ : β₀ ⊆ κ := csIter_subset_kappa S h₀
  have hA := arithClosed_reals (V := M.carrier)
  have hI := isIn_freeSystem.{u} (V := M.carrier)
  obtain ⟨z, hz, hext⟩ := exists_extendsAt hprop hlim hz₀ hl hS hEM hE
  let g : ZFSet.{u} := triples fun _ m a ↦ encode (m, ([] : List Str)) = a
  have hgM : g ∈ M.carrier := triples_mem (by arith hA)
  let w := wide freeSystem.{u}.A (pairs (IsCoded 0))
  have hρ : pairs.{u} (IsCoded 0) ∈ codedRates.{u} := mem_family.mpr ⟨0, rfl⟩
  have hwM : w ∈ M.carrier := wide_mem hI.A (trans codedRates_mem hρ)
  obtain ⟨z', hz', hpack⟩ := exists_pack (V := M.carrier) (xs := [z, E, β₀, freeSystem.{u}.A, ∅,
    codedRates, codedInclusions, codedIndices, g, w, primSet]) (by
      simp [hz, hEM, csIter_mem_M S h₀, hI.A, empty_mem, codedRates_mem, codedInclusions_mem,
        codedIndices_mem, hgM, hwM, primSet_mem])
  refine ⟨z', hz', fun {D W θ N p s q₀ G} hG hG₀ hm hpow hPN hzN hpG hpN hsG hsP hq₀ hgen hDM
    hD hDE hcov ↦ ?_⟩
  have hBd := badName_isBadName hDM hD
  have h := hpack θ N hm hzN
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h
  obtain ⟨hzN, hEN, hβN, hAN, h0N, hRN, hON, hJN, hgN, hwN, hpr⟩ := h
  have hT : freeSystem.{u}.Mem N := ⟨hAN, h0N, h0N, h0N, h0N⟩
  have C : Ctx S hκ freeSystem.{u} codedRates codedInclusions codedIndices z θ N :=
    { model := hm, power := hpow, has := hPN, sys := hT, rates := hRN, up := hON, index := hJN,
      param := hzN, trace := fun x hx ↦ (ZFSet.notMem_empty _ hx).elim }
  have C₀ := C.stage h₀ h₀κ hβN
  have hmodel {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hC : Ctx S hβ freeSystem.{u} codedRates
      codedInclusions codedIndices z θ N) {H : Set ZFSet.{u}} (hH : IsGeneric (P S hβ) H)
      {q : ZFSet.{u}} (hq : q ∈ H) (hqN : IsNGenericIn M.carrier (P S hβ) N q) :
      ArithModel (M.extend _ hH).carrier θ (genericSubmodel (P S hβ) N H) :=
    ⟨NoNewReals.model_extend hH (proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S hβ
      (csIter_shelah_extension S hprop hβ)) hH) hm hC.has.carrier hC.has.order hC.power hqN hq,
      sub_extend' hm hC.has hH hpr⟩
  have hq₀' : q₀ ∈ {t | t ∈ (P S h₀).P ∧ t ∈ G} := ⟨hgen.1, hq₀⟩
  have hm₀ := hmodel h₀ C₀ hG₀ hq₀' hgen
  -- the values for the given generic set
  obtain ⟨f, hf⟩ := exists_values_stage hκ h₀κ hG hDM hD
  obtain ⟨e, he⟩ := exists_values_stage hκ h₀κ hG hEM hE
  have hrs {D' W' : ZFSet.{u}} (hD' : Table (P S h₀) ZFSet.omega ZFSet.omega W' D') {f' : ℕ → ℕ}
      (hf' : ∀ j v : ℕ, (∃ t ∈ G, ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D') ↔ f' j = v)
      (j v : ℕ) : (∃ t ∈ {t | t ∈ (P S h₀).P ∧ t ∈ G},
        ZFSet.pair t (ZFSet.pair (zfNat j) (zfNat v)) ∈ D') ↔ f' j = v := by
    rw [← hf']
    exact ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, ht.2, h⟩, fun ⟨t, ht, h⟩ ↦ ⟨t, ⟨(hD'.mem h).1, ht⟩, h⟩⟩
  have hle := ar_lenF hm₀.arithClosed (ar_values hG₀ hm C₀.has hm₀ hEN (hrs hE he))
  rw [← lenF_congr hf he hDE] at hle
  have hW := works_of_covers hG₀ hm C₀.has hm₀ hD ⟨q₀, hq₀', hgen⟩ hle (hrs hD hf) (hcov f hf hm₀)
  obtain ⟨X, hX, hXP, -, hXG⟩ := exists_works_set (P := P S h₀) (R := codedRates) hm.elem.1
    codedRates_mem hI hBd.definable
  obtain ⟨t, htG, htX⟩ := (hXG _ hG₀).mp hW
  -- a good condition in the generic set
  have hpP := hG.subset hpG
  have hpr₀ := res_mem h₀ hpP
  have hp₀ : restrict p β₀ ∈ {t | t ∈ (P S h₀).P ∧ t ∈ G} := ⟨hpr₀, hG.upward hpG
    (csIterP_mono S (csIter_mem_M S h₀) (csIter_mem_M S hκ) h₀κ hpr₀)
    (csIter_le_restrict_self S h₀ hκ h₀κ hpP)⟩
  obtain ⟨q₁, hq₁, h1, h2⟩ := hG₀.directed htG hp₀
  obtain ⟨q₂, hq₂, h3, h4⟩ := hG₀.directed hq₀' (show s ∈ _ from ⟨hsP, hsG⟩)
  obtain ⟨q, hq, h5, h6⟩ := hG₀.directed hq₁ hq₂
  have hqN := isNGenericIn_mono hgen (h6.trans h3)
  have hworks (H) (hH : IsGeneric (P S h₀) H) (hqH : q ∈ H) :
      Works (P S h₀) freeSystem.{u} (BadAt β₀ (badName (P S h₀).P D)) codedRates N H :=
    (hXG H hH).mpr ⟨t, hH.upward hqH (hXP t htX) (h5.trans h1), htX⟩
  have hgood : Relative.GoodAt freeSystem.{u} (BadAt β₀ (badName (P S h₀).P D)) codedRates
      (P S h₀) N q := Relative.goodAt_of_generic hm C₀.has hT hI hBd.definable hRN hON hJN
    mergesR_coded (fun w a b h ↦ hBd.up _ a b h) (fun _ _ _ ↦ hBd.mono)
    (fun H hH hqH ↦ (hworks H hH hqH).avoid) fun H hH hqH ↦ (hworks H hH hqH).catch_
  have hproj := proj_stage S h₀ hκ h₀κ
  have hext' : Relative.ExtendsAt S freeSystem β₀ (badName (P S h₀).P D) codedRates
    codedInclusions codedIndices z hκ := hext D hDM W hD hDE κ hκ
  obtain ⟨r, hr, hrgood, -⟩ := hext' C h₀ (fun _ h ↦ h) h₀κ hβN hqN hgood (p := p) (W := w)
    (D := ZFSet.prod (P S hκ).P g) (E := ZFSet.prod (P S h₀).P g) (Z := ∅) (c := 0)
    { cond := hpP
      cond_mem := hpN
      rated := fun e _ ↦ ⟨_, hρ, fun m a h ↦ (mem_wide.mp h).2.2.2⟩
      small_mem := hwN
      table := table_empty _
      table_mem := prod_in hm C.has.carrier hgN
      values := table_empty _
      values_mem := prod_in hm C₀.has.carrier hgN
      demand := ⟨ZFSet.empty_subset _, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun e he ↦ by simp [zfNat] at he⟩
      demand_mem := h0N
      reads := fun i hi s' hs' hle ↦ by
        obtain ⟨r', hr', he, -⟩ := hproj.meet hpP hle
        refine ⟨r', hr'.mem_left, hr', by rw [he]; exact .refl hs', fun e he' m hm' ↦ ?_⟩
        have hω : ZFSet.IsTransitive ZFSet.omega.{u} := isOrdinal_omega.isTransitive
        obtain ⟨e, rfl⟩ := mem_omega_iff.mp (hω.mem_trans he' hi)
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hω.mem_trans hm' hi)
        have h7 : ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
          (zfNat (encode (m, ([] : List Str)))) ∈ g := triple_mem.mpr rfl
        exact ⟨_, zfNat_mem_natSet.mpr ⟨_, rfl⟩, ZFSet.pair_mem_prod.mpr ⟨he ▸ hs', h7⟩,
          ZFSet.pair_mem_prod.mpr ⟨hr'.mem_left, h7⟩⟩ }
  obtain ⟨hrq, hrN, hrp⟩ := hr
  obtain ⟨G', hG', hrG'⟩ := exists_generic M (P S hκ) hrN.1
  have hrq' : (P S hκ).Le r q := hrq ▸ csIter_le_restrict_self S h₀ hκ h₀κ hrN.1
  have hup {t : ZFSet.{u}} (h : (P S h₀).Le q t) : (P S hκ).Le r t :=
    hrq'.trans (lift_le hκ h₀κ h)
  have hrp' : (P S hκ).Le r p := hrp r hrN.1 (.refl hrN.1) (hup (h5.trans h2))
  have hsle := hup (h6.trans h4)
  have hm' := hmodel hκ C hG' hrG' hrN
  refine ⟨G', hG', hG'.upward hrG' hpP hrp', hG'.upward hrG' hsle.mem_right hsle, hm',
    fun f hf ↦ ?_⟩
  have ho : (P S hκ).one ∈ N := h0N
  obtain ⟨e, he⟩ := exists_values_stage hκ h₀κ hG' hEM hE
  have hle := ar_lenF hm'.arithClosed (ar_values hG' hm hPN hm' hEN he)
  rw [← lenF_congr hf he hDE] at hle
  refine (goodR_coded_iff hm' hle).mp ?_
  exact Relative.goodR_of_goodAt (C := (codedSystem.{u} (lenF f) (ptF f)).bad) hm hpow hPN ho hT hI
    hRN C.trace hBd.definable (fun _ _ _ ↦ hBd.mono) hrN hrgood hG' hrG' fun a ha ↦ by
      rw [← systemAt_badName (l := fun _ ↦ 0) (x := fun _ ↦ false) hκ h₀κ hG' hD hf] at ha
      exact mem_systemAt_bad.mp ha

end TopologyByExample.Forcing.MeasuredModel
