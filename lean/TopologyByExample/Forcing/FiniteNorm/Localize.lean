/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Localize
public import TopologyByExample.Forcing.FiniteNorm.Bounding
import Mathlib.Data.List.GetD
import TopologyByExample.Forcing.FiniteNorm.Count

/-!
# Localization for the forcing with good families

A function in the extension whose values at each place belong to a set of the ground model, with a
number of elements bounded by an iterated exponential of the number of points, is captured by a
small slalom of the ground model. For this we take a fusion such that the nodes below the end of
each window decide all values up to there. In each window we shrink the finite family of
large norm, so that few values are decided at each place. Using the logarithm in the norm
also gives slaloms narrow enough to preserve avoidance of lists of strings.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env
open PartitionForcing
open CreatureQSet (Saturated exists_saturated_table tower Bound widths LocalizesIn)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q r C : Pre} {o t : Finset ℕ}
  {E F X x : ZFSet.{u}} {j : ℕ}

/-- The condition `C` decides that `x` is the value at `j`. -/
private def Val (E : ZFSet.{u}) (j : ℕ) (x : ZFSet.{u}) (C : Pre) : Prop :=
  ZFSet.pair (cd C) (ZFSet.pair (en j) x) ∈ E

private theorem def_val (hE : E ∈ V) {j : (ℕ → ZFSet.{u}) → ℕ} (hj : Term V j)
    {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : DefTerm V f) {P : (ℕ → ZFSet.{u}) → Pre}
    (hP : PTerm V P) : DefinablePred V (fun ρ ↦ Val E (j ρ) (f ρ) (P ρ)) := by
  have h1 := DefTerm.en hj
  have h2 := DefTerm.cd hP
  unfold Val
  zfdef [h1, h2, hf]

section Table

variable (hE : Table (fkPoset V) (cd p) X E)
include hE

private theorem Val.mem (h : Val E j x C) : RealP V C ∧ (∃ o, FCond C o) ∧ x ∈ X := by
  obtain ⟨h1, -, h2⟩ := hE.sub _ _ _ h
  obtain ⟨q, o, hq, hqo, he⟩ := mem_P_iff.mp h1
  obtain rfl := cd_injective he
  exact ⟨hq, ⟨o, hqo⟩, h2⟩

private theorem open_val (j : ℕ) (x : ZFSet.{u}) : IsOpenIn V (Val E j x) :=
  fun C C' u h hC' hu hle ↦ by
    obtain ⟨h1, ⟨o, h2⟩, -⟩ := Val.mem hE h
    exact hE.down _ _ _ _ h (cd_le hC' h1 hu h2 hle)

/-- Finitely many values are decided by extensions with the same stem. -/
private theorem exists_vals (hsat : Saturated (fkPoset V) X E) (hp : RealP V p) (hpo : FCond p o)
    (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F) (hFX : F ⊆ ZFSet.prod ZFSet.omega X)
    (hF : ∀ j, (slice F j).Finite) (hC : RealP V C) (hCt : FCond C t) (hle : FLe C p) (w : ℕ) :
    ∃ C', RealP V C' ∧ FCond C' t ∧ FLe C' C ∧ ∀ j < w, ∃ x, Val E j x C' := by
  induction w with
  | zero => exact ⟨C, hC, hCt, .refl C, by simp⟩
  | succ j ih =>
    obtain ⟨C₁, h1, h2, h3, h4⟩ := ih
    have hX := hE.set
    obtain ⟨_, -, x₀, hx₀⟩ := hE.dense _ (zfNat_mem_omega j) _
      (cd_le h1 hp h2 hpo (h3.trans hle))
    have hx₀F : x₀ ∈ slice F j := hEF _ _ hx₀
    let l := (hF j).toFinset.toList
    have hl (x) : x ∈ l ↔ x ∈ slice F j := by simp [l]
    let g (v : ℕ) : ZFSet.{u} := l.getD v x₀
    have hgF (v : ℕ) : g v ∈ slice F j := by
      by_cases hv : v < l.length
      · rw [show g v = l[v] from List.getD_eq_getElem _ _ hv]
        exact (hl _).mp (List.getElem_mem hv)
      · rw [show g v = x₀ from List.getD_eq_default _ _ (not_lt.mp hv)]
        exact hx₀F
    have hgX (v : ℕ) : g v ∈ X := (ZFSet.pair_mem_prod.mp (hFX (hgF v))).2
    obtain ⟨C₂, h1', h2', h3', v, -, h4'⟩ := exists_decision (F := fun C v ↦ Val E j (g v) C)
      (p := C₁) (n := l.length)
      (fun v ↦ def_val hE.mem (.const j) (.const (trans hX (hgX v))) (.dp (.var 0)))
      (fun v ↦ open_val hE j (g v)) (fun v D u hD hDu h ↦ by
        refine hsat _ (cd_mem_P hD hDu) _ (en_mem_omega j) _ (hgX v) fun s hs ↦ ?_
        obtain ⟨r, o₁, -, hr, -, hro, -, rfl, hrD⟩ := le_cd_iff.mp hs
        obtain ⟨d, u', hd, hdu, hdr, h⟩ := h r o₁ hr hro hrD
        exact ⟨_, cd_le hd hr hdu hro hdr, h⟩)
      (fun D u hD hDu hDC ↦ by
        obtain ⟨s, hs, x, hx⟩ := hE.dense _ (zfNat_mem_omega j) _
          (cd_le hD hp hDu hpo (hDC.trans (h3.trans hle)))
        obtain ⟨r, o₁, -, hr, -, hro, -, rfl, hrD⟩ := le_cd_iff.mp hs
        obtain ⟨v, hv, he⟩ := List.getElem_of_mem ((hl x).mpr (hEF _ _ hx))
        refine ⟨r, o₁, hr, hro, hrD, v, hv, ?_⟩
        rw [show g v = l[v] from List.getD_eq_getElem _ _ hv, he]
        exact hx) h1 h2
    refine ⟨C₂, h1', h2', h3'.trans h3, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · obtain ⟨x, hx⟩ := h4 i hi
      exact ⟨x, open_val hE i x _ _ _ hx h1' h2' h3'⟩
    · exact ⟨_, h4'⟩

end Table

/-- The values decided at the nodes of `q` below `w`. -/
private def vals (E : ZFSet.{u}) (q : Pre) (w j : ℕ) : Set ZFSet.{u} :=
  {x | ∃ t ∈ q.S, (∀ a ∈ t, a < w) ∧ Val E j x (part t w q)}

/-- The values decided at the nodes in a window are few. -/
private def Few (V : Set ZFSet.{u}) [TransitiveModel V] (E X γ : ZFSet.{u}) (w w' : ℕ) (q : Pre) :
    Prop :=
  ∀ j, w ≤ j → j < w' → ∃ y ∈ powersetIn V X, (∀ x ∈ X, x ∈ vals E q w' j → x ∈ y) ∧
    ∃ m ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair (en j) m ∈ γ ∧ HasInjectionIn V y m

private theorem def_vals (hE : E ∈ V) {w j : (ℕ → ZFSet.{u}) → ℕ} (hw : Term V w) (hj : Term V j)
    {P : (ℕ → ZFSet.{u}) → Pre} (hP : PTerm V P) {f : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hf : DefTerm V f) : DefinablePred V (fun ρ ↦ f ρ ∈ vals E (P ρ) (w ρ) (j ρ)) := by
  have h : DefinablePred V (fun ρ ↦ Val E (j fun n ↦ ρ (n + 1)) (f fun n ↦ ρ (n + 1))
      (part (de (Finset ℕ) (ρ 0)) (w fun n ↦ ρ (n + 1)) (P fun n ↦ ρ (n + 1)))) :=
    def_val hE hj.shift hf.shift (.part (.ofDef (.var 0)) hw.shift hP.shift)
  have h2 : DefinablePred V (fun ρ ↦ ∀ a ∈ de (Finset ℕ) (ρ 0), a < w fun n ↦ ρ (n + 1)) := by
    rdef [hw]
  exact ex_coded (P := fun t ρ ↦ t ∈ (P ρ).S ∧ (∀ a ∈ t, a < w ρ) ∧
    Val E (j ρ) (f ρ) (part t (w ρ) (P ρ)))
    (.and (Term.mem (.ofDef (.var 0)) hP.S.shift) (.and h2 h))

private theorem def_few (hE : E ∈ V) (hX : X ∈ V) {γ : ZFSet.{u}} (hγ : γ ∈ V)
    {w w' : (ℕ → ZFSet.{u}) → ℕ} (hw : Term V w) (hw' : Term V w') {P : (ℕ → ZFSet.{u}) → Pre}
    (hP : PTerm V P) : DefinablePred V (fun ρ ↦ Few V E X γ (w ρ) (w' ρ) (P ρ)) := by
  have hi := definable_hasInjectionIn (V := V)
  have hPX := powersetIn_mem hX
  have h1 : DefinablePred V (fun ρ ↦ ρ 0 ∈ vals E (P fun n ↦ ρ (n + 3)) (w' fun n ↦ ρ (n + 3))
      (de ℕ (ρ 2))) :=
    def_vals hE hw'.shift.shift.shift (.ofDef (.var 2)) hP.shift.shift.shift (.var 0)
  have h2 : DefTerm V (fun ρ ↦ en (de ℕ (ρ 2))) := .en (.ofDef (.var 2))
  unfold Few
  refine all_coded (P := fun j ρ ↦ w ρ ≤ j → j < w' ρ → ∃ y ∈ powersetIn V X,
    (∀ x ∈ X, x ∈ vals E (P ρ) (w' ρ) j → x ∈ y) ∧ ∃ m ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair (en j) m ∈ γ ∧ HasInjectionIn V y m) (.imp ?_ (.imp ?_ ?_))
  · exact Term.le hw.shift (.ofDef (.var 0))
  · exact Term.lt (.ofDef (.var 0)) hw'.shift
  · zfdef [hi, h1, h2]

variable {a e : ℕ} {b c : ℕ → ℕ} {γ : ZFSet.{u}}

/-- **One window.** There is a step after which the nodes decide all values before the end of the
window, and few values at the places in the window. -/
private theorem exists_slim_step (hE : Table (fkPoset V) (cd p) X E)
    (hsat : Saturated (fkPoset V) X E) (hp : RealP V p) (hpo : FCond p o)
    (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F) (hFX : F ⊆ ZFSet.prod ZFSet.omega X)
    (hF : ∀ j, (slice F j).encard ≤ b j) (hγ : Width V c γ) (he : e ≠ 0) (i : ℕ) {C : Pre}
    (hC : RealP V C) (hCp : FLe C p) (hCo : FCond C o) {w : ℕ} (hw : ∀ a ∈ o, a < w)
    (hew : e ≤ w) (hb : ∀ j, w ≤ j → b j ≤ tower a (CreatureQSet.Num.k j))
    (hc : ∀ j, w ≤ j → CreatureQSet.Num.k j ≤ c j ^ e) :
    ∃ q w', (RealP V q ∧ FLe q p) ∧ FCond q o ∧ Step i C w q w' ∧ Few V E X γ w w' q ∧
      ∀ t ∈ q.S, (∀ a ∈ t, a < w') → ∀ j < w', ∃ x, Val E j x (part t w' q) := by
  classical
  have hX := hE.set
  have hfin (j : ℕ) : (slice F j).Finite :=
    Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hF j))
  -- numbers for the values
  have hκ (j : ℕ) : ∃ κ : ZFSet.{u} → ℕ, (∀ x ∈ slice F j, κ x < b j) ∧
      Set.InjOn κ (slice F j) := by
    obtain ⟨κ, h1, h2⟩ := (hfin j).exists_injOn_of_encard_le (t := {n : ℕ | n < b j})
      ((hF j).trans_eq (by
        rw [show {n : ℕ | n < b j} = (Finset.range (b j) : Set ℕ) by ext; simp,
          Set.encard_coe_eq_coe_finsetCard, Finset.card_range]))
    exact ⟨κ, fun x hx ↦ h1 hx, h2⟩
  choose κ hκb hκi using hκ
  have hvF {j x C} (h : Val E j x C) : x ∈ slice F j := hEF _ _ h
  obtain ⟨q, w', h1, h2, h3, h4, h5⟩ := exists_step (K := fun C ↦ RealP V C ∧ FLe C p)
    (D := fun w' _ C ↦ ∀ j < w', ∃ x, Val E j x C) (opClosed_below p)
    (fun w' t C C' _ hC' _ hc' hle h j hj ↦
      let ⟨x, hx⟩ := h j hj
      ⟨x, open_val hE j x _ _ _ hx hC'.1 hc' hle⟩)
    (fun w' t C hC hCt ↦ by
      obtain ⟨C', h1, h2, h3, h4⟩ := exists_vals hE hsat hp hpo hEF hFX hfin hC.1 hCt hC.2 w'
      exact ⟨C', ⟨h1, h3.trans hC.2⟩, h2, h3, h4⟩) ⟨hC, hCp⟩ hCo hw i (max i (a + 2 * e + 4) + 1)
    (fun q w' ↦ RealP V q → Few V E X γ w w' q) (by
      intro q w' β N y hq hqo hqC hwb hn hN hww hy hqS hD
      let T := (Finset.range w).powerset.filter (· ∈ C.S)
      have hT {t : Finset ℕ} : t ∈ T ↔ t ∈ C.S ∧ ∀ a ∈ t, a < w := by
        simp only [T, Finset.mem_filter, Finset.mem_powerset, Finset.subset_iff, Finset.mem_range]
        exact and_comm
      have hTc : T.card ≤ 2 ^ w := (Finset.card_filter_le _ _).trans_eq (by simp)
      choose! v hv using hD
      let g (u : Finset ℕ) (j : ℕ) : ℕ :=
        if u ∈ q.S ∧ (∀ a ∈ u, a < w') ∧ j < w' then κ j (v u j) else 0
      obtain ⟨N', hNN, hn', hcard⟩ := hn.few_values (w := w) (w' := w') (T := T) hew hwb hTc y g
        fun u j hj _ ↦ by
          dsimp only [g]
          split_ifs with h
          · exact (hκb j _ (hvF (hv u h.1 h.2.1 j h.2.2))).trans_le (hb j hj)
          · exact (CreatureQSet.Num.k_pos j).trans_le (CreatureQSet.le_tower a _)
      refine ⟨N', hNN, hn', fun q' hq'o hq'q hq'S hq' j hwj hjw ↦ ?_⟩
      let I := (T.image fun t ↦ g t j) ∪ (T ×ˢ N').image fun x ↦ g (x.1 ∪ y x.1 x.2) j
      have hvals {x : ZFSet.{u}} (hx : x ∈ vals E q' w' j) :
          x ∈ slice F j ∧ κ j x ∈ I := by
        obtain ⟨t, ht, htw, hx⟩ := hx
        refine ⟨hvF hx, ?_⟩
        have htq := hq'q.sub ht
        have hvt := hv t htq htw j hjw
        have hle := hq'q.part t w'
        have hxt : x = v t j := hE.uniq _ _ _ _ hx (open_val hE j _ _ _ _ hvt
          (opClosed_realP.part _ _ _ hq') (hq'o.part ht htw) hle)
        have hgt : κ j x = g t j := by
          rw [hxt]
          exact (ite_eq_left ⟨htq, htw, hjw⟩).symm
        rw [hgt]
        rcases (hq'S t htw).mp ht with h | ⟨s, hs, hsw, z, hz, rfl⟩
        · exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ (hT.mpr h))
        · exact Finset.mem_union_right _ (Finset.mem_image.mpr
            ⟨(s, z), Finset.mem_product.mpr ⟨hT.mpr ⟨hs, hsw⟩, hz⟩, rfl⟩)
      have hvfin : (vals E q' w' j).Finite := (hfin j).subset fun x hx ↦ (hvals hx).1
      have hle : (vals E q' w' j).encard ≤ c j := by
        have h1 : (vals E q' w' j).encard ≤ (I : Set ℕ).encard :=
          Set.encard_le_encard_of_injOn (fun x hx ↦ (hvals hx).2)
            fun x hx y hy h ↦ hκi j (hvals hx).1 (hvals hy).1 h
        rw [Set.encard_coe_eq_coe_finsetCard] at h1
        refine h1.trans (Nat.cast_le.mpr ?_)
        exact (Nat.pow_le_pow_iff_left he).mp ((hcard j hwj hjw).trans (hc j hwj))
      have hsX {x} (hx : x ∈ vals E q' w' j) : x ∈ X :=
        (ZFSet.pair_mem_prod.mp (hFX (hvals hx).1)).2
      obtain ⟨A, hA, hAm⟩ := finite_mem (V := V) hvfin fun x hx ↦ trans hX (hsX hx)
      have hs : PartitionForcing.size A = (vals E q' w' j).encard :=
        congrArg Set.encard (Set.ext hAm)
      refine ⟨A, (mem_powersetIn hX).mpr ⟨hA, fun x hx ↦ hsX ((hAm x).mp hx)⟩,
        fun x _ hx ↦ (hAm x).mpr hx, zfNat (c j), zfNat_mem_omega _, hγ.val j, ?_⟩
      refine (hasInjectionIn_iff_size hA (trans omega_mem (zfNat_mem_omega _)) ?_).mpr ?_
      · rw [size_zfNat]
        exact ENat.natCast_ne_top _
      · rw [hs, size_zfNat]
        exact hle)
  exact ⟨q, w', h1, h2, h3, h4 h1.1, h5⟩

/-- Below a condition there is one for which the values of a function are captured by a small
slalom. -/
private theorem exists_slim (hE : Table (fkPoset V) (cd p) X E)
    (hsat : Saturated (fkPoset V) X E) (hp : RealP V p) (hpo : FCond p o)
    (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F) (hFX : F ⊆ ZFSet.prod ZFSet.omega X)
    (hF : ∀ j, (slice F j).encard ≤ b j) (hγ : Width V c γ) (he : e ≠ 0) (hc1 : ∀ j, 1 ≤ c j)
    (hb : ∀ᶠ j in Filter.atTop, b j ≤ tower a (CreatureQSet.Num.k j))
    (hc : ∀ᶠ j in Filter.atTop, CreatureQSet.Num.k j ≤ c j ^ e) :
    ∃ q, (fkPoset V).Le q (cd p) ∧ ∃ S, Slim V X c S ∧
      ∀ n ∈ ZFSet.omega, Hit (fkPoset V) E q S n := by
  have hEV := hE.mem
  have hX := hE.set
  have hγV := hγ.mem
  have hfin (j : ℕ) : (slice F j).Finite :=
    Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hF j))
  obtain ⟨j₀, hj₀⟩ := Filter.eventually_atTop.mp (hb.and hc)
  obtain ⟨m, hm⟩ := exists_bound o
  obtain ⟨w₀, hw₀⟩ : ∃ w₀, w₀ = max m (max j₀ e) := ⟨_, rfl⟩
  obtain ⟨q₀, hq₀, hq₀o, hq₀p, hq₀v⟩ := exists_vals hE hsat hp hpo hEF hFX hfin hp hpo (.refl p) w₀
  obtain ⟨P, w, h0, h0w, hf, hKP, hG, hP, hw⟩ := exists_fusion (V := V) (p := q₀) (o := o)
    (K := fun C ↦ RealP V C ∧ FLe C p) (def_realP.and (PTerm.fle (.dp (.var 0)) (.const hp)))
    (fun _ h ↦ h.1) (G := fun _ _ w p' w' ↦ w₀ ≤ w → Few V E X γ w w' p' ∧
      ∀ t ∈ p'.S, (∀ a ∈ t, a < w') → ∀ j < w', ∃ x ∈ X, Val E j x (part t w' p')) (by
      have h1 : DefinablePred V (fun ρ ↦ Few V E X γ (de ℕ (ρ 1)) (de ℕ (ρ 0)) (dp (ρ 2))) :=
        def_few hEV hX hγV (.ofDef (.var 1)) (.ofDef (.var 0)) (.dp (.var 2))
      have h2 (f g : (ℕ → ZFSet.{u}) → ℕ) (t : (ℕ → ZFSet.{u}) → Finset ℕ)
          (P : (ℕ → ZFSet.{u}) → Pre) (hf : Term V f) (hg : Term V g) (ht : Term V t)
          (hP : PTerm V P) : DefinablePred V (fun ρ ↦ ∃ x ∈ X, Val E (f ρ) x
            (part (t ρ) (g ρ) (P ρ))) :=
        .bex' (.const hX) (def_val hEV hf.shift (.var 0) (.part ht.shift hg.shift hP.shift))
      refine .imp (by rdef) (h1.and ?_)
      pdef [h2]) (fun i C w hC hCo hw ↦ by
      by_cases hww : w₀ ≤ w
      · obtain ⟨q, w', h1, h2, h3, h4, h5⟩ := exists_slim_step hE hsat hp hpo hEF hFX hF hγ he i
          hC.1 hC.2 hCo hw (by omega) (fun j hj ↦ (hj₀ j (by omega)).1)
          fun j hj ↦ (hj₀ j (by omega)).2
        exact ⟨q, w', h1, h2, h3, fun _ ↦ ⟨h4, fun t ht htw j hj ↦
          let ⟨x, hx⟩ := h5 t ht htw j hj
          ⟨x, (Val.mem hE hx).2.2, hx⟩⟩⟩
      · obtain ⟨q, w', h1, h2, h3, -⟩ := exists_step (D := fun _ _ _ ↦ True) (opClosed_below p)
          (fun _ _ _ _ _ _ _ _ _ _ ↦ trivial) (fun _ t C hC hCt ↦ ⟨C, hC, hCt, .refl C, trivial⟩)
          hC hCo hw i i (fun _ _ ↦ True) fun _ _ _ N _ _ _ _ _ hn _ _ _ _ _ ↦
            ⟨N, subset_rfl, hn, fun _ _ _ _ ↦ trivial⟩
        exact ⟨q, w', h1, h2, h3, fun h ↦ (hww h).elim⟩) ⟨hq₀, hq₀p⟩ hq₀o (w₀ := w₀)
      fun a ha ↦ (hm a ha).trans_le (by omega)
  have hmono := hf.strictMono
  have hwi (i : ℕ) : w₀ ≤ w i := h0w ▸ hmono.monotone (Nat.zero_le i)
  -- the slalom
  let S := ZFSet.pairSep (fun n x ↦ (de ℕ n < w₀ ∧ Val E (de ℕ n) x q₀) ∨ ∃ i, w i ≤ de ℕ n ∧
    de ℕ n < w (i + 1) ∧ x ∈ vals E (P (i + 1)) (w (i + 1)) (de ℕ n)) ZFSet.omega X
  have hSV : S ∈ V := by
    refine pairSep_mem ?_ omega_mem hX
    refine DefinablePred.or (P := fun ρ ↦ de ℕ (ρ 0) < w₀ ∧ Val E (de ℕ (ρ 0)) (ρ 1) q₀)
      (Q := fun ρ ↦ ∃ i, w i ≤ de ℕ (ρ 0) ∧ de ℕ (ρ 0) < w (i + 1) ∧
        ρ 1 ∈ vals E (P (i + 1)) (w (i + 1)) (de ℕ (ρ 0))) ?_ ?_
    · have h1 : DefinablePred V (fun ρ ↦ Val E (de ℕ (ρ 0)) (ρ 1) q₀) :=
        def_val hEV (.ofDef (.var 0)) (.var 1) (.const hq₀)
      exact .and (by rdef) h1
    · have h1 : DefinablePred V (fun ρ ↦ ρ 2 ∈ vals E (P (de ℕ (ρ 0) + 1)) (w (de ℕ (ρ 0) + 1))
          (de ℕ (ρ 1))) :=
        def_vals hEV (Term.at hw (.succ (.ofDef (.var 0)))) (.ofDef (.var 1))
          (PTerm.at hP (.succ (.ofDef (.var 0)))) (.var 2)
      exact ex_coded (P := fun i ρ ↦ w i ≤ de ℕ (ρ 0) ∧ de ℕ (ρ 0) < w (i + 1) ∧
        ρ 1 ∈ vals E (P (i + 1)) (w (i + 1)) (de ℕ (ρ 0)))
        (.and (by rdef [Term.at hw]) (.and (by rdef [Term.at hw]) h1))
  have hS {j : ℕ} {x : ZFSet.{u}} : ZFSet.pair (zfNat j) x ∈ S ↔ x ∈ X ∧
      ((j < w₀ ∧ Val E j x q₀) ∨ ∃ i, w i ≤ j ∧ j < w (i + 1) ∧
        x ∈ vals E (P (i + 1)) (w (i + 1)) j) := by
    have hd : de ℕ (zfNat.{u} j) = j := nt_zfNat j
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2⟩ ↦ ⟨_, zfNat_mem_omega j, x, h1, rfl, ?_⟩⟩
    · rintro ⟨_, -, _, hx, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hd] at h
      exact ⟨hx, h⟩
    · rw [hd]
      exact h2
  have hSs : S ⊆ ZFSet.prod ZFSet.omega X := fun z hz ↦ by
    obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  clear_value S
  have hr := realP_limit hP hw (o := o) (I := Set.univ) (STerm.real (.setOf (P := fun _ _ ↦ True)
    (.prop' _)))
  have hro := hf.limit_cond (I := Set.univ) fun n ↦ ⟨n, trivial, le_rfl⟩
  have hrq : FLe (limit P w o Set.univ) q₀ := h0 ▸ hf.limit_le Set.univ 0
  refine ⟨_, cd_le hr hp hro hpo (hrq.trans hq₀p), S, ⟨hSV, hSs, fun j ↦ ?_⟩, fun n hn s hs ↦ ?_⟩
  · rcases Nat.lt_or_ge j w₀ with hj | hj
    · refine le_trans (Set.encard_le_one_iff.mpr fun x y hx hy ↦ ?_) (by exact_mod_cast hc1 j)
      have h {x} (hx : x ∈ slice S j) : Val E j x q₀ := by
        rcases (hS.mp hx).2 with h | ⟨i, h1, -⟩
        exacts [h.2, absurd (hj.trans_le (hwi i)) (not_lt.mpr h1)]
      exact hE.uniq _ _ _ _ (h hx) (h hy)
    · obtain ⟨i, h1, h2⟩ := CreatureQSet.exists_block hmono (h0w.symm ▸ hj)
      obtain ⟨y, -, hy, m, -, hm, hi⟩ := (hG i (hwi i)).1 j h1 h2
      have hmc : m = zfNat (c j) := (isFunction_of_isFunc hγ.func).2 _ _ _ hm (hγ.val j)
      have h3 := size_le_of_injection hi
      rw [hmc, size_zfNat] at h3
      refine (Set.encard_le_encard fun x hx ↦ ?_).trans h3
      obtain ⟨hxX, ⟨h, -⟩ | ⟨k, h4, h5, h6⟩⟩ := hS.mp hx
      · exact absurd h (not_lt.mpr hj)
      · have h7 : k < i + 1 := hmono.lt_iff_lt.mp (h4.trans_lt h2)
        have h8 : i < k + 1 := hmono.lt_iff_lt.mp (h1.trans_lt h5)
        obtain rfl : k = i := by omega
        exact hy x hxX h6
  · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨r, u, -, hrr, -, hru, -, rfl, hrl⟩ := le_cd_iff.mp hs
    rcases Nat.lt_or_ge j w₀ with hj | hj
    · obtain ⟨x, hx⟩ := hq₀v j hj
      exact ⟨_, cd_le hrr hrr hru hru (.refl r), x,
        open_val hE j x _ _ _ hx hrr hru (hrl.trans hrq), hS.mpr
          ⟨(Val.mem hE hx).2.2, .inl ⟨hj, hx⟩⟩⟩
    · obtain ⟨i, h1, h2⟩ := CreatureQSet.exists_block hmono (h0w.symm ▸ hj)
      obtain ⟨v, hv, -, a, ha, hwa⟩ := hru.exists_longer hru.stem (w (i + 1))
      have hrP := hrl.trans (hf.limit_le Set.univ (i + 1))
      have ht := (hf.step i).tidy v (hrP.sub hv)
      obtain ⟨x, hxX, hx⟩ := (hG i (hwi i)).2 _ ht (fun _ ↦ lt_of_mem_low) j h2
      exact ⟨_, cd_le (hrr.above v) hrr (hru.above hv) hru (above_fle v r), x,
        open_val hE j x _ _ _ hx (hrr.above v) (hru.above hv)
          (((hrP.above v).trans (above_le_part ha hwa _)).trans (above_fle _ _)),
        hS.mpr ⟨hxX, .inr ⟨i, h1, h2, _, ht, fun _ ↦ lt_of_mem_low, hx⟩⟩⟩

/-- **Localization.** Functions in an extension by the forcing with good families, with values in
the sections of a relation of the ground model of bounded size, are captured by slaloms of the
ground model whenever a power of the width eventually dominates the logarithm. -/
theorem fkPoset_localizes_log {M N : CTM.{u}} (hMN : M.carrier ⊆ N.carrier) (H : Set ZFSet.{u})
    (hH : IsGeneric (fkPoset N.carrier) H) :
    LocalizesIn (CreatureQSet.widthsAbove CreatureQSet.Num.k M.carrier)
      (Bound M.carrier) N.carrier (N.extend _ hH).carrier := by
  intro c γ hγ hcg hc1 hcw X hXM F hF hFX ⟨b, ⟨_, a, hb⟩, hFb⟩ f hf hfun hfF
  have hX := hMN hXM
  have hγN : Width N.carrier c γ := ⟨hMN hγ.mem, hγ.func, hγ.val⟩
  obtain ⟨p, hp, E, hE, hs, hEF, hsat⟩ := exists_saturated_table hH hX hF hf hfun hfF
  have hh := hE.definable_hit
  have hsl := definable_slim hγN hX
  obtain ⟨e, hce⟩ : ∃ e, ∀ᶠ j in Filter.atTop, CreatureQSet.Num.k j ≤ c j ^ e := hcw
  obtain ⟨q, hq, ⟨S, -, hS, hhit⟩, -⟩ := hH.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ S ∈ N.carrier, Slim N.carrier X c S ∧
      ∀ n ∈ ZFSet.omega, Hit (fkPoset N.carrier) E q S n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨v, o, hv', hvo, rfl⟩ := mem_P_iff.mp hv
      obtain ⟨q, hq, S, hS, h⟩ := exists_slim (a := a + 1) (e := e + 1) (hE.below hvp) hsat hv'
        hvo hEF hFX hFb hγN (Nat.succ_ne_zero e) hc1 (hb.mono fun j hj ↦ hj.trans_eq
          (tower_tower a 1 (CreatureQSet.Num.k j)))
          (hce.mono fun j hj ↦ hj.trans (Nat.pow_le_pow_right (hc1 j) (Nat.le_succ e)))
      exact ⟨q, hq.mem_left, hq, S, hS.mem, hS, h⟩)
  refine ⟨S, hS, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact hE.captured hS.mem hH hfun hs hq (hhit n hn) hz

/-- In particular, the forcing localizes at all wide widths. -/
theorem fkPoset_localizes {M N : CTM.{u}} (hMN : M.carrier ⊆ N.carrier) (H : Set ZFSet.{u})
    (hH : IsGeneric (fkPoset N.carrier) H) :
    LocalizesIn (widths M.carrier) (Bound M.carrier) N.carrier (N.extend _ hH).carrier := by
  intro c γ hγ hcg hc1 hcw
  obtain ⟨e, he⟩ := hcw
  exact fkPoset_localizes_log hMN H hH c γ hγ hcg hc1
    ⟨e, he.mono fun _ hj ↦ Nat.lt_two_pow_self.le.trans hj⟩

end TopologyByExample.Forcing.FiniteNorm
