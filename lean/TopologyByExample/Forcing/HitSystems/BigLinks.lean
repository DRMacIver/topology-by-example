/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Proper
public import TopologyByExample.Forcing.FiniteNorm.Model
public import TopologyByExample.Forcing.ProperModels.BigFamilyWindows
public import TopologyByExample.Forcing.HitSystems.FullTests
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Pure extensions for big families whose nodes put sets near a point

Consider the forcing with big families and a family of finite sets which has members passing any
given test below all conditions. For each test every condition has an extension with the same stem
all of whose parts above longer nodes put a member passing the test into the family. In an interval
there are only finitely many of these nodes, and the union of the members put there passes the
test as well. As the system of neighbourhoods is full, all late points are limits of these unions.
So for a late point and a neighbourhood there is an extension with the same stem for which the
nodes in a long interval put members contained in the neighbourhood into the family.

A sequence of such extensions, for consecutive intervals, has a lower bound with the same stem. Its
nodes above the stem begin in one of the intervals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel SubOstaszewski PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B E Z W c : ZFSet.{u}} {p q : Pre}
  {o s t : Finset ℕ} {κ : Bool} {T : Pre → Prop}

/-! ### Links and their limits -/

/-- The condition `q` is an extension of `p` with the same stem `o`. Its big family has a window
from `u` to `v`, and the parts above the nodes before `v` have the property `T`. -/
structure Link (o : Finset ℕ) (T : Pre → Prop) (u : ℕ) (p q : Pre) (v : ℕ) : Prop where
  cond : Cond q o
  le : Below' q p
  lt : u < v
  window : Window q.Z u u v
  good : ∀ t ∈ q.S, t ≠ o → (∀ a ∈ t, a < v) → T (above t q)

/-- The property `T` passes to conditions of the model which are below. -/
def Inherits (V : Set ZFSet.{u}) (T : Pre → Prop) : Prop :=
  ∀ C C' t, T C → RealP V C' → Cond C' t → Below' C' C → T C'

/-- The limit of a sequence of links. -/
def linkLimit (o : Finset ℕ) (P : ℕ → Pre) (w : ℕ → ℕ) : Pre :=
  ⟨{z | z.Nonempty ∧ ∃ i, z ∈ (P (i + 1)).Z ∧ ∀ a ∈ z, w i ≤ a ∧ a < w (i + 1)},
    {s | s = o ∨ ∃ i, ∃ t ∈ (P (i + 1)).S, t ≠ o ∧ (∀ a ∈ t, a ∉ o → w i ≤ a ∧ a < w (i + 1)) ∧
      Ext t s ∧ s ∈ (P (i + 1)).S}⟩

/-- **Limits of links.** A sequence of links in the model has a lower bound with the same stem all
of whose parts above longer nodes have the property. -/
theorem exists_limit_of_links (hT : Inherits V T) {P : ℕ → Pre} {w : ℕ → ℕ}
    (hPt : PTerm V (fun ρ ↦ P (de ℕ (ρ 0)))) (hwt : Term V (fun ρ ↦ w (de ℕ (ρ 0))))
    (hw : ∀ a ∈ o, a < w 0) (h : ∀ i, Link o T (w i) (P i) (P (i + 1)) (w (i + 1))) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q (P 0) ∧ ∀ s ∈ q.S, s ≠ o → T (above s q) := by
  have hmono : StrictMono w := strictMono_nat_of_lt_succ fun i ↦ (h i).lt
  have hle {i j : ℕ} (hij : i ≤ j) : Below' (P j) (P i) := by
    induction j, hij using Nat.le_induction with
    | base => exact .refl _
    | succ j _ ih => exact (h j).le.trans ih
  have hreal : RealP V (linkLimit o P w) := by
    refine PTerm.real (P := fun _ ↦ linkLimit o P w) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold linkLimit
    rdef [PTerm.at hPt, Term.at hwt]
  -- elements of a node outside the stem
  have hnew {i : ℕ} {t : Finset ℕ} (ht : t ∈ (P (i + 1)).S) (hto : t ≠ o) : ∃ a ∈ t, a ∉ o := by
    by_contra! hno
    exact hto (Finset.Subset.antisymm hno ((h i).cond.ext t ht).1)
  -- later members of the family refine the earlier families
  have hlate {i : ℕ} {t s z : Finset ℕ} (ht : t ∈ (P (i + 1)).S) (hto : t ≠ o)
      (htw : ∀ a ∈ t, a ∉ o → w i ≤ a ∧ a < w (i + 1)) (hts : Ext t s)
      (hz : z ∈ (linkLimit o P w).Z) (hsz : Below s z) : ∃ y ∈ (P (i + 1)).Z, y ⊆ z := by
    obtain ⟨⟨b, hb⟩, l, hzl, hzw⟩ := hz
    obtain ⟨a, ha, hao⟩ := hnew ht hto
    have h1 : w i < w (l + 1) :=
      (htw a ha hao).1.trans_lt ((hsz a (hts.1 ha) b hb).trans (hzw b hb).2)
    exact (hle (show i + 1 ≤ l + 1 from hmono.lt_iff_lt.mp h1)).refine z hzl
  have hc : Cond (linkLimit o P w) o := by
    refine ⟨?_, .inl rfl, ?_, ?_⟩
    · refine big_of_windows fun k m ↦ ?_
      let i := max k m
      have hi : i ≤ w i := hmono.le_apply
      exact ⟨_, _, _, _, (le_max_left k m).trans hi, (le_max_right k m).trans hi, (h i).window,
        fun z hz hzw ↦ ⟨(h i).cond.nonempty z hz, i, hz, hzw⟩⟩
    · rintro s (rfl | ⟨i, t, -, -, -, -, hs⟩)
      exacts [.refl _, (h i).cond.ext s hs]
    · rintro s hs z hz hsz
      rcases hs with rfl | ⟨i, t, ht, hto, htw, hts, hs⟩
      · obtain ⟨-, l, hzl, hzw⟩ := hz
        obtain ⟨x, hx, h0, hS⟩ := (h l).cond.step s (h l).cond.stem z hzl hsz
        refine ⟨x, hx, h0, .inr ⟨l, _, hS, fun he ↦ ?_, fun a ha has ↦ ?_, .refl _, hS⟩⟩
        · obtain ⟨a, ha⟩ := h0
          have : a ∈ s := he ▸ Finset.mem_union_right _ ha
          exact lt_irrefl a (hsz a this a (hx ha))
        · exact hzw a (hx ((Finset.mem_union.mp ha).resolve_left has))
      · obtain ⟨y, hy, hyz⟩ := hlate ht hto htw hts hz hsz
        obtain ⟨x, hx, h0, hS⟩ := (h i).cond.step s hs y hy (hsz.mono hyz)
        exact ⟨x, hx.trans hyz, h0, .inr ⟨i, t, ht, hto, htw,
          hts.trans (hsz.mono (hx.trans hyz)).ext, hS⟩⟩
  refine ⟨linkLimit o P w, hreal, hc, ⟨?_, ?_⟩, ?_⟩
  · rintro z ⟨-, i, hz, -⟩
    exact (hle (Nat.zero_le _)).refine z hz
  · rintro s (rfl | ⟨i, t, -, -, -, -, hs⟩)
    exacts [(hle (Nat.zero_le 1)).sub (h 0).cond.stem, (hle (Nat.zero_le _)).sub hs]
  · rintro s (hso | ⟨i, t, ht, hto, htw, hts, hs⟩) hne
    · exact (hne hso).elim
    have hti := (h i).cond.above ht
    refine hT _ _ s ((h i).good t ht hto fun a ha ↦ ?_) (hreal.above s)
      (hc.above (.inr ⟨i, t, ht, hto, htw, hts, hs⟩)) ⟨fun z hz ↦ ?_, fun s' hs' ↦ ?_⟩
    · by_cases hao : a ∈ o
      exacts [(hw a hao).trans_le (hmono.monotone (Nat.zero_le _)), (htw a ha hao).2]
    · obtain ⟨y, hy, hyz⟩ := hlate ht hto htw hts hz.1 hz.2
      exact ⟨y, ⟨hy, (hz.2.anti hts.1).mono hyz⟩, hyz⟩
    · obtain ⟨hs', hss⟩ := hs'
      have hts' := hts.trans hss
      rcases hs' with rfl | ⟨j, t', ht', hto', htw', hts₂, hs'⟩
      · exact (hne (hss.antisymm ((h i).cond.ext s hs))).elim
      obtain rfl : i = j := by
        have hij {a : ℕ} (h1 : w i ≤ a ∧ a < w (i + 1)) (h2 : w j ≤ a ∧ a < w (j + 1)) : i = j := by
          have := hmono.lt_iff_lt.mp (h1.1.trans_lt h2.2)
          have := hmono.lt_iff_lt.mp (h2.1.trans_lt h1.2)
          omega
        rcases hts'.linear hts₂ with h' | h'
        · obtain ⟨a, ha, hao⟩ := hnew ht hto
          exact hij (htw a ha hao) (htw' a (h'.1 ha) hao)
        · obtain ⟨a, ha, hao⟩ := hnew ht' hto'
          exact hij (htw a (h'.1 ha) hao) (htw' a ha hao)
      exact ⟨hs', hts'⟩

/-! ### One property at all nodes -/

/-- For a dense property every condition has an extension with the same stem all of whose parts
above longer nodes have the property. -/
theorem exists_all_nodes (hD : DefP V T) (hT : Inherits V T)
    (hdense : ∀ r t, RealP V r → Cond r t → ∃ r' t', RealP V r' ∧ Cond r' t' ∧ Below' r' r ∧ T r')
    (hp : RealP V p) (hpo : Cond p o) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ ∀ s ∈ q.S, s ≠ o → T (above s q) := by
  have hD' : DefNP V (fun _ d ↦ RealP V d ∧ T d) :=
    ((FiniteNorm.def_realP.and hD).reindex fun _ ↦ 1).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, hqo, hqp, h⟩ := exists_skeleton (𝒳 := fun _ ↦ True) (.prop' _) hD' hD'
    (fun _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ h ↦ h)
    (fun _ d t hd h hdt ↦ ⟨hd.above t, hT _ _ t h.2 (hd.above t) (hdt.above hdt.stem)
      (above_le t d)⟩) hp trivial hpo fun q s _ hq hqs _ ↦ by
        obtain ⟨d, t, hd, hdt, hdq, h⟩ := hdense q s hq hqs
        exact ⟨d, t, hd, ⟨hd, h⟩, hdt, hdq⟩
  refine ⟨q, hq, hqo, hqp, fun s hs hso ↦ ?_⟩
  obtain ⟨d, -, hd, -, hle⟩ := h s hs hso
  exact hT _ _ s hd.2 (hq.above s) (hqo.above hs) hle

/-! ### Nodes which put sets near a point -/

/-- The condition `C` puts a member into the family which is related to `c`. -/
def Put (B A E c : ZFSet.{u}) (C : Pre) : Prop :=
  ∃ F ∈ A, ZFSet.pair c F ∈ B ∧ ZFSet.pair (cd C) F ∈ E

theorem Put.mono {c' : ZFSet.{u}} {C : Pre} (h : Put B A E c C)
    (hc : ∀ F, ZFSet.pair c F ∈ B → ZFSet.pair c' F ∈ B) : Put B A E c' C :=
  let ⟨F, hF, h1, h2⟩ := h
  ⟨F, hF, hc F h1, h2⟩

/-- Members of the family stay in the family below stronger conditions. -/
theorem inherits_of_isFamily (hE : IsFamily (fmPoset V) A E) (R : ZFSet.{u} → Prop) :
    Inherits V fun C ↦ ∃ F ∈ A, R F ∧ ZFSet.pair (cd C) F ∈ E := by
  rintro C C' u ⟨F, hF, hR, h⟩ hC' hu hle
  obtain ⟨C₀, o₀, h1, h2, he⟩ := mem_P_iff.mp (ZFSet.pair_mem_prod.mp (hE.sub h)).1
  obtain rfl := cd_injective he
  exact ⟨F, hF, hR, hE.down h (cd_le hC' h1 hu h2 hle)⟩

theorem inherits_put (hE : IsFamily (fmPoset V) A E) : Inherits V (Put B A E c) :=
  inherits_of_isFamily hE _

section Definable

variable {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P Q : (ℕ → ZFSet.{u}) → Pre}
  {m m' : (ℕ → ZFSet.{u}) → ℕ}

theorem def_put (hB : B ∈ V) (hA : A ∈ V) (hE : E ∈ V) (hf : DefTerm V f) (hP : PTerm V P) :
    DefinablePred V (fun ρ ↦ Put B A E (f ρ) (P ρ)) := by
  have hc := (DefTerm.cd hP).shift
  have hf' := hf.shift
  unfold Put
  zfdef [hc, hf']

theorem def_link (hB : B ∈ V) (hA : A ∈ V) (hE : E ∈ V) (o : Finset ℕ) (hf : DefTerm V f)
    (hm : Term V m) (hP : PTerm V P) (hQ : PTerm V Q) (hm' : Term V m') :
    DefinablePred V (fun ρ ↦ Link o (Put B A E (f ρ)) (m ρ) (P ρ) (Q ρ) (m' ρ)) := by
  have h : DefinablePred V (fun ρ ↦ Put B A E (f fun n ↦ ρ (n + 1))
      (above (de (Finset ℕ) (ρ 0)) (Q fun n ↦ ρ (n + 1)))) :=
    def_put hB hA hE hf.shift (.above (.ofDef (.var 0)) hQ.shift)
  have h' : DefinablePred V (fun ρ ↦ Cond (Q ρ) o ∧ Below' (Q ρ) (P ρ) ∧ m ρ < m' ρ ∧
      Window (Q ρ).Z (m ρ) (m ρ) (m' ρ) ∧ ∀ t : Finset ℕ, t ∈ (Q ρ).S → t ≠ o →
        (∀ a ∈ t, a < m' ρ) → Put B A E (f ρ) (above t (Q ρ))) := by
    have hw := STerm.window hQ.Z hm hm hm'
    pdef [hP, hQ, hm, hm', hw, h]
  exact h'.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2, h3, h4, h5⟩ ↦ ⟨h1, h2, h3, h4, h5⟩,
    fun ⟨h1, h2, h3, h4, h5⟩ ↦ ⟨h1, h2, h3, h4, h5⟩⟩

end Definable

/-- **Links for late points.** After some countable ordinal, for each point, each neighbourhood and
each number there is a link from `p` whose nodes put members contained in the neighbourhood into
the family. -/
theorem exists_bound_links (hZ : Z ∈ V) (hs : IsDenseSystemIn V Z) (hf : IsFullIn V Z)
    (hA : A ∈ V) (hAs : A ⊆ finSets V) (hAi : IsKind V κ A) (hE : IsFamily (fmPoset V) A E)
    (hl : FarFam V Z κ (fmPoset V) A E)
    (hBc : ∀ y ∈ aleph1In V, ∀ m ∈ ZFSet.omega.{u}, ∀ F ∈ A,
      Near Z y m F → ZFSet.pair (ZFSet.pair y m) F ∈ B)
    (hp : RealP V p) (hpo : Cond p o) :
    ∃ γ ∈ aleph1In V, ∀ y ∈ aleph1In V, γ ∈ y → ∀ m ∈ ZFSet.omega.{u}, ∀ u : ℕ, ∃ q v,
      RealP V q ∧ Link o (Put B A E (ZFSet.pair y m)) u p q v := by
  have hEV := hE.mem
  have hsh := definable_shuns (i := κ) hZ
  obtain ⟨W, hWs, hWV, hWi, hAW⟩ := hAi.exists_superset hAs
  let S := ZFSet.pairSep (fun G F ↦ F ⊆ G) (finSets V) A
  have hS : S ∈ V := pairSep_mem (by zfdef) finSets_mem hA
  have hSm {G F : ZFSet.{u}} (hG : G ∈ finSets V) : ZFSet.pair G F ∈ S ↔ F ∈ A ∧ F ⊆ G :=
    TreePoset.pair_mem_sep.trans (and_iff_right hG)
  obtain ⟨γ, hγ, h⟩ := hf.exists_bound_levels hs hZ (i := κ) (W := W) (l₀ := 0)
    (R := fun l G ↦ G ⊆ W ∧ ∃ q, RealP V q ∧ ∃ v, Link o (Put S A E G) (de ℕ l) p q v) (by
      refine .and (by zfdef) (ex_pre (ex_coded (P := fun v ρ ↦
        Link o (Put S A E (ρ 2)) (de ℕ (ρ 1)) p (dp (ρ 0)) v) ?_))
      exact def_link hS hA hEV o (.var 3) (.ofDef (.var 2)) (.const hp) (.dp (.var 1))
        (.ofDef (.var 0)))
    hWi (fun _ _ h ↦ h.1) fun u _ τ hτ ↦ by
      have hτV := trans tests_mem hτ
      let D (C : Pre) : Prop := ∃ F ∈ A, Shuns V Z κ τ F ∧ ZFSet.pair (cd C) F ∈ E
      have hD : DefP V D := by
        have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 1))) := .cd (.dp (.var 1))
        unfold DefP
        zfdef [hc, hsh]
      obtain ⟨q, hq, hqo, hqp, hqD⟩ := exists_all_nodes hD (inherits_of_isFamily hE _)
        (fun r t hr hrt ↦ by
          obtain ⟨x, -, hx, hxD⟩ := hl _ (cd_mem_P hr hrt) τ hτ
          obtain ⟨r', t', -, hr', -, hrt', -, rfl, hle⟩ := le_cd_iff.mp hx
          exact ⟨r', t', hr', hrt', hle, hxD⟩) hp hpo
      obtain ⟨v₀, hv₀⟩ := hqo.big.exists_window u u
      let v := max v₀ (u + 1)
      -- the nodes before the end of the window
      let I (t : Finset ℕ) : Prop := t ∈ q.S ∧ t ≠ o ∧ ∀ a ∈ t, a < v
      have hI (t) (ht : I t) : D (above t q) := hqD t ht.1 ht.2.1
      choose! F hFA hFτ hFE using hI
      have hfin : {t | I t}.Finite := (Finset.finite_toSet (Finset.range v).powerset).subset
        fun t ht ↦ Finset.mem_coe.mpr (Finset.mem_powerset.mpr fun a ha ↦
          Finset.mem_range.mpr (ht.2.2 a ha))
      let G := ZFSet.sep (fun x ↦ ∃ t, I t ∧ x ∈ F t) (aleph1In V)
      have hG : G ∈ finSets V := by
        refine mem_finSets.mpr ⟨ZFSet.sep_subset, ?_⟩
        refine (hfin.biUnion fun t ht ↦ (mem_finSets.mp (hAs (hFA t ht))).2).subset fun x hx ↦ ?_
        obtain ⟨-, t, ht, hx⟩ := ZFSet.mem_sep.mp hx
        exact Set.mem_biUnion (x := t) ht hx
      refine ⟨G, hG, ⟨fun x hx ↦ ?_, q, hq, v, ?_⟩, shuns_of_forall fun x hx ↦ ?_⟩
      · obtain ⟨-, t, ht, hx⟩ := ZFSet.mem_sep.mp hx
        exact hAW _ (hFA t ht) hx
      · rw [show de ℕ (zfNat.{u} u) = u from nt_zfNat u]
        refine ⟨hqo, hqp, le_max_right v₀ (u + 1), hv₀ v (le_max_left _ _), fun t ht hto htv ↦ ?_⟩
        have hI' : I t := ⟨ht, hto, htv⟩
        exact ⟨F t, hFA t hI', (hSm hG).mpr ⟨hFA t hI', fun x hx ↦ ZFSet.mem_sep.mpr
          ⟨(mem_finSets.mp (hAs (hFA t hI'))).1 hx, t, hI', hx⟩⟩, hFE t hI'⟩
      · obtain ⟨-, t, ht, hx⟩ := ZFSet.mem_sep.mp hx
        exact ⟨F t, hx, hFτ t ht⟩
  refine ⟨γ, hγ, fun y hy hγy m hm u ↦ ?_⟩
  obtain ⟨G, hG, ⟨-, q, hq, v, hv⟩, hGy⟩ := h u (Nat.zero_le _) y hy hγy m hm
  rw [show de ℕ (zfNat.{u} u) = u from nt_zfNat u] at hv
  refine ⟨q, v, hq, ⟨hv.cond, hv.le, hv.lt, hv.window, fun t ht hto htv ↦ ?_⟩⟩
  obtain ⟨F, hF, hFG, h⟩ := hv.good t ht hto htv
  exact ⟨F, hF, hBc y hy m hm F hF fun x hx ↦ hGy x (((hSm hG).mp hFG).2 hx), h⟩

end TopologyByExample.Forcing.FilterMiller
