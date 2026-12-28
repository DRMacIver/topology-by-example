/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Labels
import TopologyByExample.Forcing.FanGuides.Divide
import TopologyByExample.Forcing.TestSystems.Limit
import TopologyByExample.Forcing.NoNewReals.NameChain
import all TopologyByExample.Forcing.Iteration.CS.Proper

/-!
# The limit step for guides

Good conditions extend at limit stages of a countable support iteration, if they extend at all
earlier stages. The condition is constructed by the labelled fusion along a cofinal sequence of
stages in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PPointLimit.Setup PartitionTight
open RandomGuess (Table Proj Has Rules proj_stage exists_task)
open PartitionPromise (Widths Guide)

variable {b v : ℕ → ZFSet.{u}} {A B Bd D E K N O J W Y e p q w x κ β θ : ZFSet.{u}}

/-! ### Trivial tables -/

section Trivial

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V} {k s : ZFSet.{u}}

/-- The table of the function with all values empty. -/
@[expose] noncomputable def emptyTable (PP A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod PP (ZFSet.prod (finSeqs A) {∅})

theorem mem_emptyTable {PP w t X : ZFSet.{u}} : ZFSet.pair w (ZFSet.pair t X) ∈ emptyTable PP A ↔
    w ∈ PP ∧ t ∈ finSeqs A ∧ X = ∅ := by
  unfold emptyTable
  rw [ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.mem_singleton]

theorem emptyTable_in (hm : Model V θ N) (hP : Has N P) (hIn : InN N A B K W) :
    emptyTable P.P A ∈ N := by
  have h0 : (∅ : ZFSet.{u}) ∈ N := nat_in hm hIn.base 0
  have h1 : ({∅} : ZFSet.{u}) ∈ N := by
    have h := nat_in hm hIn.base 1
    have h2 : zfNat.{u} 1 = {∅} := by
      ext x
      simp [zfNat]
    exact h2 ▸ h
  exact Model.prod_mem hm hP.carrier (Model.prod_mem hm hIn.seqs h1)

theorem emptyTable_tab (hW : Widths V A B K W)
    (h0 : ∀ t ∈ finSeqs A, ZFSet.pair (zfNat 0) (ZFSet.pair t ∅) ∈ W) (m : ℕ) :
    Tab A B W P (zfNat m) (emptyTable P.P A) := by
  have hB {t : ZFSet.{u}} (ht : t ∈ finSeqs A) : (∅ : ZFSet.{u}) ∈ B := by
    obtain ⟨_, -, _, -, X, hX, he⟩ := hW.sub _ (h0 t ht)
    obtain ⟨-, he₁⟩ := ZFSet.pair_inj.mp he
    exact (ZFSet.pair_inj.mp he₁).2 ▸ hX
  refine ⟨fun z hz ↦ ?_, fun {p q x} hle h ↦ ?_, fun h h' ↦ ?_, fun h ↦ ?_, fun r hr t ht ↦ ?_⟩
  · obtain ⟨r, hr, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨t, ht, X, hX, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain rfl := ZFSet.mem_singleton.mp hX
    exact ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.pair_mem_prod.mpr ⟨ht, hB ht⟩⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨hle.mem_left, (ZFSet.pair_mem_prod.mp h).2⟩
  · rw [(mem_emptyTable.mp h).2.2, (mem_emptyTable.mp h').2.2]
  · obtain ⟨-, ht, rfl⟩ := mem_emptyTable.mp h
    exact (mem_slice hW).mpr (width_le hW (Nat.zero_le m) (h0 _ ht))
  · exact ⟨r, ∅, P.le_refl r hr, mem_emptyTable.mpr ⟨hr, ht, rfl⟩⟩

/-- Trivial tables interpret each other. -/
theorem emptyTable_reads (hW : Widths V A B K W)
    (h0 : ∀ t ∈ finSeqs A, ZFSet.pair (zfNat 0) (ZFSet.pair t ∅) ∈ W) (hpr : Proj P Q k)
    (hs : s ∈ Q.P) :
    Reads A B P Q k (emptyTable P.P A) (emptyTable Q.P A) (restrict s k) s := by
  intro u _ s' _ hle
  obtain ⟨r, hr, rfl⟩ := hpr.glue hs hle
  refine ⟨r, hr.mem_left, hr, P.le_refl _ hle.mem_left, fun t ht _ ↦ ⟨∅, ?_,
    mem_emptyTable.mpr ⟨hle.mem_left, ht, rfl⟩, mem_emptyTable.mpr ⟨hr.mem_left, ht, rfl⟩⟩⟩
  exact ((emptyTable_tab (P := P) hW h0 0).mem
    (mem_emptyTable.mpr ⟨hle.mem_left, ht, rfl⟩)).2.2

theorem emptyTable_free {a PP : ZFSet.{u}} : Free P b v (emptyTable PP A) a := by
  intro w _ n X hX
  obtain ⟨-, -, rfl⟩ := mem_emptyTable.mp hX
  exact fun x hx ↦ (ZFSet.notMem_empty x hx).elim

/-- If the two posets are the same then covered values of the interpretation are covered values of
the table. -/
theorem Reads.free {u : ZFSet.{u}} (hr : Reads A B Q Q k E D p p)
    (hres : ∀ r ∈ Q.P, restrict r k = r) (g : Guide V N A W b v)
    (hD : Table Q (finSeqs A) B J D) (hup : Q.Le u p) (hf : Free Q b v E u) : Free Q b v D u := by
  intro w hw n X hX
  obtain ⟨r, hrQ, -, h2, h3⟩ := hr _ (g.seq n) w hw.mem_left (hw.trans hup)
  obtain ⟨X', -, h4, h5⟩ := h3 _ (g.seq n) fun _ h ↦ h
  rw [hres r hrQ] at h2 h4
  obtain rfl := hD.unique h5 (hD.down h2 hX)
  exact hf r (h2.trans hw) n _ h4

end Trivial

section Limit

variable {M : CTM.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ}

/-- Proper iterations preserve the first uncountable cardinal. -/
theorem aleph1_stage (hprop : CSIterAllProper M S) {k : ZFSet.{u}} (hk : k ∈ insert κ κ)
    (G : Set ZFSet.{u}) (hG : IsGeneric (P S hk) G) :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH S hk (csIter_shelah_extension S hprop hk)) hG

/-- **The rules of the fusion** hold for the labels. -/
private theorem rules (hprop : CSIterAllProper M S) (H : Ctx S hβ A B K W θ N b v)
    (hC : Codes M.carrier A B W b v O Y Bd) (hw : w ∈ M.carrier)
    (hwf : ZFSet.IsFunc ZFSet.omega (N ∩ β) w) (hinc : ∀ i : ℕ, stage w i ∈ stage w (i + 1))
    (hcof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage w i) (he : e ∈ M.carrier)
    (hen : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) e)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S A B K W N hl) :
    Rules S hβ θ N w (labels (P S hβ) (finSeqs A) B O N) (GoodS S (finSeqs A) B O Y Bd N w)
      (Sup S hβ (finSeqs A) B Bd w) (PreAt S hβ (finSeqs A) B Bd w)
      (Ref (P S hβ) (finSeqs A) B O Y Bd N e) := by
  have hm := H.model
  have hN := hm.elem.1
  have hW := H.widths
  have g := H.guide
  have hIn := H.params
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have info (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
    ZFSet.mem_inter.mp (apply_mem_codomain hwf (zfNat_mem_omega i))
  have sub (i : ℕ) : stage w i ⊆ β := (csIter_isOrdinal S hβ).isTransitive _ (info i).2
  have grow (i : ℕ) : stage w i ⊆ stage w (i + 1) :=
    ((csIter_isOrdinal S hβ).mem (info (i + 1)).2).isTransitive _ (hinc i)
  have inM {s J D F E : ZFSet.{u}} (h1 : s ∈ N) (h2 : J ∈ N) (h3 : D ∈ N) (h4 : F ∈ N)
      (h5 : E ∈ N) : InM M s J D F E :=
    ⟨hm.trans h1, hm.trans h2, hm.trans h3, hm.trans h4, hm.trans h5⟩
  refine
    { model := hm, mem := hw, func := hwf, inc := hinc, cof := hcof
      labels := labels_mem hS hB hC.widths_mem hN, labels_sub := ZFSet.sep_subset
      label := fun x hx ↦ ?_
      goodDef := definable_goodS hW hN hC hw
      supDef := definable_sup hS hB hC.bad_mem hw, preDef := definable_pre hS hB hC.bad_mem hw
      refDef := definable_ref hS hB hC.widths_mem hC.path_mem hC.bad_mem hN he
      preMono := ?_, supMono := ?_, mixed := ?_, refine_ := ?_, extend := ?_ }
  · obtain ⟨s, hs, J, hJ, D, hD, F, hF, E, hE, rfl, hsP, -⟩ := exists_of_mem_labels hC hx
    exact ⟨s, hsP, hs, _,
      (PartitionPromise.pair_mem_parts (trans hN (ZFSet.mem_sep.mp hx).1)).2, rfl⟩
  · rintro i x t t' ⟨s, h1, J, h2, D, h3, F, h4, E, h5, rfl, h6, h7⟩ hle
    exact ⟨s, h1, J, h2, D, h3, F, h4, E, h5, rfl, h6, fun w hw hwt ↦ h7 w hw (hwt.trans hle)⟩
  · rintro i x t t' ⟨s, h1, J, h2, D, h3, F, h4, E, h5, rfl, h6, h7⟩ hle
    exact ⟨s, h1, J, h2, D, h3, F, h4, E, h5, rfl, h6, fun w hw hwt ↦ h7 w hw (hwt.trans hle)⟩
  · intro i hi q hq h
    refine (goodS_iff hW hN g hC hwf hi hq).mpr (.of_dense hW hN g hq fun u hu ↦ ?_)
    obtain ⟨u', e, h1, h2, h3⟩ := h u hu
    exact ⟨u', e, h1, h2, (goodS_iff hW hN g hC hwf hi h2.mem_right).mp h3⟩
  · intro i hi q s y a hq hG hx haq has hsup
    have hi' : stage w (i + 1) ∈ insert κ κ :=
      ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (info (i + 1)).2)
    obtain ⟨s, hsN, J, hJN, D, hDN, F, hFN, E, hEN, heq, hsP, ⟨m, rfl⟩, hDt⟩ :=
      exists_of_mem_labels hC hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    change Sup S hβ (finSeqs A) B Bd w (zfNat i) (lab s (slice A B W (zfNat m)) D F E) a at hsup
    obtain ⟨h1, h2, h3⟩ := (sup_iff hC hwf hi (inM hsN hJN hDN hFN hEN)).mp hsup
    have H1 := H.stage hi (sub i) (info i).1
    have H2 := H.stage hi' (sub (i + 1)) (info (i + 1)).1
    obtain ⟨c, hcN, j, hj, hcj⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hen.1 (zfNat_mem_omega i))
    have hce : ZFSet.pair (zfNat i) (ZFSet.pair c j) ∈ e := hcj ▸
      pair_apply_mem (isFunction_of_isFunc hen.1)
        ((dom_eq_of_isFunc hen.1).symm ▸ zfNat_mem_omega i)
    have h0 : (P S hi).one ∈ N := nat_in hm hsN 0
    obtain ⟨a', ha', s', hs', h4, h5, m', D', hD', E', hE', h6, h7, h8, h9, h10, h11, h12⟩ :=
      push hW hm H1.power hIn H1.has H.has (info i).1 h0 (proj_stage S hi hβ (sub i)) g
        (aleph1_stage hprop hi) hq ((goodS_iff hW hN g hC hwf hi hq.1).mp hG) h1 hEN hDt hDN hsP hsN
        h2 haq has ((free_iff hi (sub i) h1 haq.mem_left).mp h3) hcN i
    obtain ⟨E₁, hE₁, h16, h17, h18⟩ := exists_divide_mem hW hm hIn H1.has H2.has H.has
      (nat_in hm hsN m') (info i).1 (info (i + 1)).1 (grow i) (proj_stage S hi hi' (grow i))
      (proj_stage S hi' hβ (sub (i + 1))) h6 hD' h7 hE' h4.mem_left hs'
      (hm.restrict_mem hs' (info i).1) (hm.restrict_mem hs' (info (i + 1)).1) h8
    have hin := inM hs' (slice_in hm hIn (nat_in hm hsN m')) hD' hE' hE₁
    refine ⟨a', s', _, ha', mem_labels hC hm hIn hs' h4.mem_left hD' h6 hE' hE₁, h4, h5,
      (preAt_iff hC hwf hi hi' hin).mpr ⟨h7, h16, h17, h18,
        (free_iff hi (sub i) h7 ha'.mem_left).mpr h9⟩,
      (ref_iff hC g hN (inM hsN hJN hDN hFN hEN) hin h6).mpr
        ⟨h10, h11, c, hcN, ⟨j, hj, hce⟩, h12⟩⟩
  · intro i hi hi' q s y a hq hG hx hpre
    obtain ⟨s, hsN, J, hJN, D, hDN, F, hFN, E, hEN, heq, hsP, hJ, hDt⟩ :=
      exists_of_mem_labels hC hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hin := inM hsN hJN hDN hFN hEN
    change PreAt S hβ (finSeqs A) B Bd w (zfNat i) (lab s J D F E) a at hpre
    obtain ⟨h1, h2, h3, h4, -⟩ := (preAt_iff hC hwf hi hi' hin).mp hpre
    have hrr : restrict (restrict s (stage w (i + 1))) (stage w i) = restrict s (stage w i) :=
      restrict_restrict_of_subset (grow i)
    obtain ⟨r, hr, hrG, hrf⟩ := ih _ hi' (info (i + 1)).2
      (H.stage hi' (sub (i + 1)) (info (i + 1)).1) hi (grow i) (info i).1 hq
      ((goodS_iff hW hN g hC hwf hi hq.1).mp hG) (p := restrict s (stage w (i + 1)))
      ⟨res_mem hi' hsP, hm.restrict_mem hsN (info (i + 1)).1, hJ, h2, hEN, h1, hFN,
        hrr.symm ▸ h4⟩
    refine ⟨r, hr, (goodS_iff hW hN g hC hwf hi' hr.2.1.1).mpr hrG, fun v hv hvr hvs hvp ↦
      (sup_iff hC hwf hi' hin).mpr ⟨h2, h3, ?_⟩⟩
    obtain ⟨-, -, -, -, h5⟩ := (preAt_iff hC hwf hi hi' hin).mp hvp
    refine (free_iff hi' (sub (i + 1)) h2 hv).mpr (hrf v hvr (hrr.symm ▸ hvs) ?_)
    exact (free_iff hi (sub i) h1 hvs.mem_left).mp h5

/-- A sequence of conditions in the generic set and of tables, each of which refines its
predecessor. -/
structure Thread (Q : ForcingPoset M.carrier) (A B W N : ZFSet.{u}) (b v : ℕ → ZFSet.{u})
    (e : ZFSet.{u}) (G : Set ZFSet.{u}) (s D : ℕ → ZFSet.{u}) : Prop where
  mem : ∀ i, s i ∈ G
  table : ∀ i, ∃ m : ℕ, Tab A B W Q (zfNat m) (D i)
  step : ∀ i, Refines Q A B W N b v e i (D i) (s (i + 1)) (D (i + 1))

variable {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {s D' : ℕ → ZFSet.{u}}

/-- The values given by the generic set grow along the sequence. -/
theorem Thread.grow (H : Thread Q A B W N b v e G s D') (hG : IsGeneric Q G)
    (hS : finSeqs A ∈ M.carrier) (hB : B ∈ M.carrier) (hN : ∀ i, D' i ∈ M.carrier) {t X : ZFSet.{u}}
    (ht : t ∈ finSeqs A) {i j : ℕ} (hij : i ≤ j)
    (hX : ∃ w ∈ G, ZFSet.pair w (ZFSet.pair t X) ∈ D' i) :
    ∃ X', X ⊆ X' ∧ ∃ w ∈ G, ZFSet.pair w (ZFSet.pair t X') ∈ D' j := by
  induction hij with
  | refl => exact ⟨X, fun _ h ↦ h, hX⟩
  | @step j _ ih =>
    obtain ⟨X₁, h1, w, hw, h2⟩ := ih
    obtain ⟨m, hm⟩ := H.table j
    obtain ⟨m', hm'⟩ := H.table (j + 1)
    obtain ⟨X₂, w', hw', h3⟩ := exists_val hG hm' hS hB (hN _) ht
    obtain ⟨u, hu, h4, h5⟩ := hG.directed hw hw'
    exact ⟨X₂, h1.trans ((H.step j).under _ _ _ _ (hm.down h4 h2) (hm'.down h5 h3)), w', hw', h3⟩

/-- The values of each table are covered at each place. -/
theorem Thread.free (H : Thread Q A B W N b v e G s D') (hG : IsGeneric Q G)
    (hS : finSeqs A ∈ M.carrier) (hB : B ∈ M.carrier) (hN : ∀ i, D' i ∈ M.carrier)
    (g : Guide M.carrier N A W b v) (i l : ℕ) {w X : ZFSet.{u}} (hw : w ∈ G)
    (hX : ZFSet.pair w (ZFSet.pair (b l) X) ∈ D' i) : X ⊆ v l := by
  obtain ⟨X₁, h1, w', hw', h2⟩ := H.grow hG hS hB hN (g.seq l) (j := max i (l + 1) + 1)
    ((le_max_left _ _).trans (Nat.le_succ _)) ⟨w, hw, hX⟩
  obtain ⟨X₂, h3, h4⟩ := (H.step (max i (l + 1))).safe l
    (Nat.lt_of_succ_le (le_max_right i (l + 1)))
  obtain ⟨m, hm⟩ := H.table (max i (l + 1) + 1)
  exact h1.trans (val_unique hG hm hw' h2 (H.mem _) h4 ▸ h3)

/-- Successive refinements fulfil every task in the submodel. -/
theorem Refines.fulfils
    (step : ∀ i, Refines Q A B W N b v e i (D' i) (s (i + 1)) (D' (i + 1)))
    (hen : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) e) {c : ZFSet.{u}} (hc : c ∈ N) :
    ∃ i, Fulfils Q A B W N b c (D' (i + 1)) (s (i + 1)) := by
  obtain ⟨i, -, j, -, hj⟩ := exists_task hen hc 0
  obtain ⟨c', -, ⟨j', -, hj'⟩, h⟩ := (step i).task
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hen.1).2 _ _ _ hj' hj)
  exact ⟨i, h⟩

/-- The generic set works for the submodel. -/
theorem Thread.works (H : Thread Q A B W N b v e G s D') (hG : IsGeneric Q G)
    (hS : finSeqs A ∈ M.carrier) (hB : B ∈ M.carrier)
    (hN : ∀ i, D' i ∈ M.carrier) (g : Guide M.carrier N A W b v)
    (hen : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) e) : Works Q A B W N b v G := by
  constructor
  · intro D hD hd
    obtain ⟨i, h⟩ := Refines.fulfils H.step hen hD
    obtain ⟨n, d, hdN, h1, h2⟩ := h.dense hd
    exact ⟨n, d, hG.upward (H.mem _) h1.mem_right h1, hdN, h2⟩
  · intro Z hZ j hj hZt
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨i, h⟩ := Refines.fulfils H.step hen hZ
    obtain ⟨m, h1⟩ := h.table ⟨j, hZt⟩
    refine ⟨m, fun n hn w hw X hX ↦ ?_⟩
    obtain ⟨m', hm'⟩ := H.table (i + 1)
    obtain ⟨X', w', hw', h2⟩ := exists_val hG hm' hS hB (hN _) (g.seq n)
    obtain ⟨u, hu, h3, h4⟩ := hG.directed hw hw'
    exact (h1 n hn u X X' (hZt.down h3 hX) (hm'.down h4 h2)).trans
      (H.free hG hS hB hN g (i + 1) n hw' h2)

/-- **The limit step**, including the empty iteration. -/
theorem extendsAt_limit (hprop : CSIterAllProper M S) (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S A B K W N hl) :
    ExtendsAt S A B K W N hβ := by
  intro θ k q p J D E b v H hk hkb hkN hq hG Pr
  have hm := H.model
  have hN := hm.elem.1
  have hW := H.widths
  have g := H.guide
  have hIn := H.params
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hb := csIter_isOrdinal S hβ
  rcases (csIter_isOrdinal S hk).mem_trichotomous hb with hlt | rfl | hgt
  · obtain ⟨w, hw, hwf, hz, hi, hc⟩ := csIter_limit_cofinal_seq hm.mem hm.regular hm.omega hm.elem
      (csIter_mem_M S hβ) hb hlim hlt hkN
    obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hN omega_mem) omega_mem
      (ZFSet.pair_mem_prod.mpr ⟨hkN, zfNat_mem_omega 0⟩)
      (isCountableIn_prod hN omega_mem hm.elem.2.1 isCountableIn_omega)
    have hz' : stage w 0 = k := hz
    subst k
    obtain ⟨O, Y, Bd, hC⟩ := exists_codes hW g
    have L := rules hprop H hC hw hwf hi hc he hen ih
    have Hk := H.stage hk hkb hkN
    have h1 : (P S hβ).one ∈ N := nat_in hm hkN 0
    obtain ⟨hpP, hpN, ⟨m, rfl⟩, hDt, hDN, hEt, hEN, hread⟩ := Pr
    have hpr := proj_stage S hk hβ hkb
    have hE₁ := emptyTable_in hm Hk.has hIn
    have hD₁ := emptyTable_in hm H.has hIn
    have hJ := slice_in hm hIn (nat_in hm hkN m)
    have hsup {s D E' t : ZFSet.{u}} (hs : s ∈ N) (hD : D ∈ N) (hE' : E' ∈ N) :=
      sup_iff (S := S) (hβ := hβ) (t := t) hC hwf hk (⟨hm.trans hs, hm.trans hJ, hm.trans hD,
        hm.trans hE', hm.trans hE'⟩ : InM M s (slice A B W (zfNat m)) D E' E')
    -- All labels start with the trivial tables if the values of `E` are not covered.
    obtain ⟨r, hrP, hres, hbelow, hr⟩ := L.exists_fusion (p := p) (q₀ := q)
      hq ((goodS_iff hW hN g hC hwf hk hq.1).mpr hG)
      (mem_labels hC hm hIn hpN hpP hDN hDt hEN hEN)
      (mem_labels hC hm hIn hpN hpP hD₁ (emptyTable_tab hW H.start m) hE₁ hE₁)
      (mem_labels hC hm hIn h1 (P S hβ).one_mem_P hD₁ (emptyTable_tab hW H.start m) hE₁ hE₁)
      (fun t _ ↦ (hsup hpN hD₁ hE₁).mpr ⟨emptyTable_tab hW H.start m,
        emptyTable_reads hW H.start hpr hpP, emptyTable_free⟩)
      (fun t _ ↦ (hsup h1 hD₁ hE₁).mpr ⟨emptyTable_tab hW H.start m,
        emptyTable_reads hW H.start hpr (P S hβ).one_mem_P, emptyTable_free⟩)
    have hthread (G) (hGg : IsGeneric (P S hβ) G) (hrG : r ∈ G) : ∃ s D' : ℕ → ZFSet.{u},
        Thread (P S hβ) A B W N b v e G s D' ∧ (∀ i, D' i ∈ N) ∧
          ∀ a ∈ G, (P S hk).Le a (restrict p (stage w 0)) → Free (P S hk) b v E a → D' 0 = D := by
      obtain ⟨x, h1, h2, h3, -, h4⟩ := hr G hGg hrG
      choose s hs J hJ D' hD' F hF E' hE' hl h5 h6 h7 using
        fun i ↦ exists_of_mem_labels hC (h1 i)
      have hin (i : ℕ) : InM M (s i) (J i) (D' i) (F i) (E' i) :=
        ⟨trans hN (hs i), trans hN (hJ i), trans hN (hD' i), trans hN (hF i), trans hN (hE' i)⟩
      refine ⟨s, D', ⟨fun i ↦ h2 i _ _ (hl i), fun i ↦ ?_, fun i ↦ ?_⟩, hD', fun a ha hap hf ↦ ?_⟩
      · obtain ⟨m, hm⟩ := h6 i
        have h := h7 i
        rw [hm] at h
        exact ⟨m, h⟩
      · have h := h3 i
        rw [hl i, hl (i + 1)] at h
        exact (ref_iff hC g hN (hin i) (hin (i + 1)) (h7 (i + 1))).mp h
      · have h9 := h4 a ha hap ((hsup hpN hDN hEN).mpr
          ⟨hEt, hread, (free_iff hk hkb hEt hap.mem_left).mpr hf⟩)
        exact (lab_inj.mp ((hl 0).symm.trans h9)).2.2.1
    have hworks : GoodAt (P S hβ) A B W N b v r := fun G hGg hrG ↦ by
      obtain ⟨s, D', h, hN', -⟩ := hthread G hGg hrG
      exact h.works hGg hS hB (fun i ↦ trans hN (hN' i)) g hen
    refine ⟨r, ⟨hres, ?_, fun v hv hvr hvp ↦ hbelow v hvr
      (proj_le hk hvp (res_mem hk hpP))⟩, hworks, fun u hur hup hf ↦ ?_⟩
    · exact RandomGuess.isNGeneric_of_generic hm H.has hrP fun G hGg hrG X hX hXd ↦
        (hworks G hGg hrG).meets_dense hm H.has hIn.seqs hX hXd
    · intro u' hu' n X hX
      obtain ⟨G, hGg, huG⟩ := exists_generic M (P S hβ) hu'.mem_left
      have huG' := hGg.upward huG hu'.mem_right hu'
      have hrG := hGg.upward huG' hrP hur
      have hle := csIter_le_restrict_self S hk hβ hkb hur.mem_left
      obtain ⟨s, D', h, hN', h0⟩ := hthread G hGg hrG
      obtain rfl := h0 _ (hGg.upward huG' hle.mem_right hle) hup hf
      exact h.free hGg hS hB (fun i ↦ trans hN (hN' i)) g 0 n huG hX
  · refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, hG, fun v hvr hvp hf ↦ ?_⟩
    · rwa [res_self Pr.cond] at hv
    · have hr := Pr.reads
      rw [res_self Pr.cond] at hr hvp
      rw [res_self hvr.mem_left] at hvp hf
      exact hr.free (fun r hr ↦ res_self hr) g Pr.table hvp hf
  · exact (ZFSet.mem_irrefl β (hkb hgt)).elim

/-- For an iteration of limit length it suffices to prove the successor step. -/
theorem extendsAt_of_succ (hprop : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hsucc : ∀ γ (hγ : γ ∈ κ), ExtendsAt S A B K W N (ZFSet.mem_insert_of_mem _ hγ) →
      ExtendsAt S A B K W N (ZFSet.mem_insert_of_mem _ (hlim γ hγ))) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), ExtendsAt S A B K W N hα := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα
    have ha := csIter_isOrdinal S hα
    change ExtendsAt S A B K W N hα
    rcases Classical.em (∀ γ ∈ α, insert γ γ ∈ α) with h | h
    · refine extendsAt_limit hprop h fun δ hδ hd ↦ ?_
      exact ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hd) rfl hδ
    push Not at h
    obtain ⟨γ, hg, hnot⟩ := h
    have heq : α = insert γ γ := by
      rcases (ZFSet.isOrdinal_succ (ha.mem hg)).mem_trichotomous ha with h | h | h
      · exact (hnot h).elim
      · exact h.symm
      rcases ZFSet.mem_insert_iff.mp h with hEq | hlt
      · exact (ZFSet.mem_irrefl α (hEq ▸ hg)).elim
      exact (ZFSet.mem_irrefl α (ha.isTransitive.mem_trans hlt hg)).elim
    subst α
    have hγ := csIter_subset_kappa S hα hg
    change ExtendsAt S A B K W N (ZFSet.mem_insert_of_mem _ (hlim γ hγ))
    exact hsucc γ hγ (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hg) rfl
      (ZFSet.mem_insert_of_mem _ hγ))

end Limit

end TopologyByExample.Forcing.FanIteration
