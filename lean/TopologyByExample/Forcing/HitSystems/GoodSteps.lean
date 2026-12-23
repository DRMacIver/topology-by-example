/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Model
public import TopologyByExample.Forcing.HitSystems.FullTests
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Steps for good families whose new nodes put sets near a point

Consider the forcing with good families and a family of finite sets which has late members below all
conditions. For each test every condition has an extension with the same stem all of whose parts
above longer nodes put a member passing the test into the family. In the next step of a fusion there
are only finitely many new nodes above the stem, and the union of the members decided there passes
the test as well. As the system of neighbourhoods is full, all late points are limits of these
unions. So for a late point and a neighbourhood there is a step for which the parts above the new
nodes over the stem put members contained in the neighbourhood into the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PPointLimit SubOstaszewski
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env env_mem

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Z A B E c c' : ZFSet.{u}} {p q r d C : Pre}
  {o s t v : Finset ℕ} {w w' i j : ℕ} {κ : Bool}

/-! ### Changing the later part of a condition -/

/-- The condition `q` is an extension of `p` with the same stem `o` and the same nodes below `w`. -/
structure Alters (o : Finset ℕ) (w : ℕ) (q p : Pre) : Prop where
  cond : FCond q o
  ref : ∀ z ∈ q.Z, ∃ y ∈ p.Z, y ⊆ z
  sub : q.S ⊆ p.S
  tidy : Tidy w q
  keep : ∀ s, (∀ a ∈ s, a < w) → s ∈ p.S → s ∈ q.S

theorem Alters.le (h : Alters o w q p) : FLe q p := ⟨⟨0, fun z hz _ ↦ h.ref z hz⟩, h.sub⟩

/-- The result of a step can be changed beyond the end of its window. -/
theorem Step.alter (h : Step i p w q w') (hr : Alters o w' r q) : Step i p w r w' where
  lt := h.lt
  ref z hz := by
    obtain ⟨y, hy, hyz⟩ := hr.ref z hz
    obtain ⟨x, hx, hxy⟩ := h.ref y hy
    exact ⟨x, hx, hxy.trans hyz⟩
  sub := hr.sub.trans h.sub
  keep s hs hsw := hr.keep s (fun a ha ↦ (hsw a ha).trans h.lt) (h.keep s hs hsw)
  window := by
    obtain ⟨b, F, hb, hn, hF⟩ := h.window
    refine ⟨b, F, hb, hn, fun n hn ↦ ⟨(hF n hn).1, ?_⟩⟩
    obtain ⟨h1, h2, h3, h4⟩ := (hF n hn).2
    refine ⟨h1, h2, h3, fun s hs hsw ↦ ?_⟩
    obtain ⟨x, hx, hx0, hsx⟩ := h4 s hs hsw
    refine ⟨x, hx, hx0, hr.keep _ (fun a ha ↦ ?_) hsx⟩
    rcases Finset.mem_union.mp ha with ha | ha
    exacts [(hsw a ha).trans h.lt, (h3 a (hx ha)).2]
  tidy := hr.tidy

/-- For a dense open set there is a change of the later part after which all parts above longer
nodes over the stem are in the set. -/
theorem exists_alters {D : Pre → Prop} (hD : DefP V D) (hDo : IsOpenIn V D)
    (hdense : ∀ r t, RealP V r → FCond r t → ∃ r' t', RealP V r' ∧ FCond r' t' ∧ FLe r' r ∧ D r')
    (hp : RealP V p) (hpo : FCond p o) (ho : ∀ a ∈ o, a < w) (ht : Tidy w p) :
    ∃ q, RealP V q ∧ Alters o w q p ∧ AllIn D (part o w q) o := by
  have hcl := opClosed_realP (V := V)
  obtain ⟨C, hC, hCo, hCp, h⟩ := exists_allIn hD hDo hdense (hcl.part p o w hp)
    (hpo.part hpo.stem ho)
  have hle := glue_fle hCp
  have hg := FCond.glue hCp hCo hpo ho
  obtain ⟨b, hb⟩ := hle.exists_trim
  have hgr := hcl.glue p o w C hp hC
  have ht' := ht.glue hCp hCo
  have hc := hg.trim b
  refine ⟨_, hcl.trim _ b hgr, ⟨hc, hb, hle.sub, ht', fun s hs hsp ↦ (mem_glue hCp hCo hs).mpr hsp⟩,
    h.mono hDo (hcl.part _ _ _ (hcl.trim _ b hgr)) (hc.part hc.stem ho) ?_⟩
  exact ((trim_fle b _).part o w).trans part_glue

/-! ### New nodes which put sets near a point -/

/-- The condition `C` puts a member into the family which is related to `c`. -/
@[expose] def Put (B A E c : ZFSet.{u}) (C : Pre) : Prop :=
  ∃ F ∈ A, ZFSet.pair c F ∈ B ∧ ZFSet.pair (cd C) F ∈ E

/-- The parts above the new nodes over the stem put members related to `c` into the family. -/
@[expose] def New (B A E : ZFSet.{u}) (o : Finset ℕ) (c : ZFSet.{u}) (w w' : ℕ) (d : Pre) : Prop :=
  ∀ v ∈ d.S, (∀ a ∈ v, a < w') → low w v = o → v ≠ o → Put B A E c (above v d)

/-- The condition `d` is the result of a step from `p` with suitable new nodes. -/
@[expose] def Leads (B A E : ZFSet.{u}) (o : Finset ℕ) (c : ZFSet.{u}) (p : Pre) (i w : ℕ)
    (d : Pre) : Prop :=
  FCond d o ∧ ∃ w', Step i p w d w' ∧ New B A E o c w w' d

theorem Put.mono (h : Put B A E c C)
    (hc : ∀ F ∈ A, ZFSet.pair c F ∈ B → ZFSet.pair c' F ∈ B) : Put B A E c' C :=
  let ⟨F, hF, h1, h2⟩ := h
  ⟨F, hF, hc F hF h1, h2⟩

theorem Leads.mono (h : Leads B A E o c p i w d)
    (hc : ∀ F ∈ A, ZFSet.pair c F ∈ B → ZFSet.pair c' F ∈ B) : Leads B A E o c' p i w d :=
  let ⟨h1, w', h2, h3⟩ := h
  ⟨h1, w', h2, fun v hv hvw hvo hne ↦ (h3 v hv hvw hvo hne).mono hc⟩

/-- Members of the family stay in the family below stronger conditions. -/
theorem isOpenIn_of_isFamily (hE : IsFamily (fkPoset V) A E) (R : ZFSet.{u} → Prop) :
    IsOpenIn V fun C ↦ ∃ F ∈ A, R F ∧ ZFSet.pair (cd C) F ∈ E := by
  rintro C C' u ⟨F, hF, hR, h⟩ hC' hu hle
  obtain ⟨C₀, o₀, h1, h2, he⟩ := mem_P_iff.mp (ZFSet.pair_mem_prod.mp (hE.sub h)).1
  obtain rfl := cd_injective he
  exact ⟨F, hF, hR, hE.down h (cd_le hC' h1 hu h2 hle)⟩

theorem isOpenIn_put (hE : IsFamily (fkPoset V) A E) : IsOpenIn V (Put B A E c) :=
  isOpenIn_of_isFamily hE _

section Definable

variable {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P Q : (ℕ → ZFSet.{u}) → Pre}
  {m m' : (ℕ → ZFSet.{u}) → ℕ} {g : (ℕ → ZFSet.{u}) → Finset ℕ}

theorem def_put (hB : B ∈ V) (hA : A ∈ V) (hE : E ∈ V) (hf : DefTerm V f) (hP : PTerm V P) :
    DefinablePred V (fun ρ ↦ Put B A E (f ρ) (P ρ)) := by
  have hc := DefTerm.cd hP
  unfold Put
  zfdef
  exacts [hf.shift, hc.shift]

theorem def_allIn_put (hB : B ∈ V) (hA : A ∈ V) (hE : E ∈ V) (hf : DefTerm V f) (hP : PTerm V P)
    (hg : Term V g) : DefinablePred V (fun ρ ↦ AllIn (Put B A E (f ρ)) (P ρ) (g ρ)) := by
  have h : DefinablePred V (fun ρ ↦ Put B A E (f fun n ↦ ρ (n + 1))
      (above (de (Finset ℕ) (ρ 0)) (P fun n ↦ ρ (n + 1)))) :=
    def_put hB hA hE hf.shift (.above (.ofDef (.var 0)) hP.shift)
  unfold AllIn
  exact all_coded (P := fun u ρ ↦ u ∈ (P ρ).S → u ≠ g ρ → Put B A E (f ρ) (above u (P ρ)))
    (.imp (Term.mem (.ofDef (.var 0)) hP.S.shift)
      (.imp (.not (Term.eq (.ofDef (.var 0)) hg.shift)) h))

theorem def_new (hB : B ∈ V) (hA : A ∈ V) (hE : E ∈ V) (o : Finset ℕ) (hf : DefTerm V f)
    (hm : Term V m) (hm' : Term V m') (hP : PTerm V P) :
    DefinablePred V (fun ρ ↦ New B A E o (f ρ) (m ρ) (m' ρ) (P ρ)) := by
  have h : DefinablePred V (fun ρ ↦ Put B A E (f fun n ↦ ρ (n + 1))
      (above (de (Finset ℕ) (ρ 0)) (P fun n ↦ ρ (n + 1)))) :=
    def_put hB hA hE hf.shift (.above (.ofDef (.var 0)) hP.shift)
  have hv : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de (Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  have h1 : DefinablePred V (fun ρ ↦ ∀ a ∈ de (Finset ℕ) (ρ 0), a < m' fun n ↦ ρ (n + 1)) := by
    have := hm'.shift
    rdef [hm']
  unfold New
  exact all_coded (P := fun v ρ ↦ v ∈ (P ρ).S → (∀ a ∈ v, a < m' ρ) → low (m ρ) v = o → v ≠ o →
    Put B A E (f ρ) (above v (P ρ))) (.imp (Term.mem hv hP.S.shift) (.imp h1
      (.imp (Term.eq (.low hm.shift hv) (.const o)) (.imp (.not (Term.eq hv (.const o))) h))))

theorem def_leads (hB : B ∈ V) (hA : A ∈ V) (hE : E ∈ V) (o : Finset ℕ) (hf : DefTerm V f)
    (hP : PTerm V P) (hm : Term V m) (hm' : Term V m') (hQ : PTerm V Q) :
    DefinablePred V (fun ρ ↦ Leads B A E o (f ρ) (P ρ) (m ρ) (m' ρ) (Q ρ)) := by
  unfold Leads
  refine .and (PTerm.fcond hQ (.const o)) (ex_coded (P := fun w' ρ ↦
    Step (m ρ) (P ρ) (m' ρ) (Q ρ) w' ∧ New B A E o (f ρ) (m' ρ) w' (Q ρ)) (.and ?_ ?_))
  · exact PTerm.step hm.shift hP.shift hm'.shift hQ.shift (.ofDef (.var 0))
  · exact def_new hB hA hE o hf.shift hm'.shift (.ofDef (.var 0)) hQ.shift

theorem def_alters (o : Finset ℕ) (hm : Term V m) (hQ : PTerm V Q) (hP : PTerm V P) :
    DefinablePred V (fun ρ ↦ Alters o (m ρ) (Q ρ) (P ρ)) := by
  have h : DefinablePred V (fun ρ ↦ FCond (Q ρ) o ∧ (∀ z ∈ (Q ρ).Z, ∃ y ∈ (P ρ).Z, y ⊆ z) ∧
      (Q ρ).S ⊆ (P ρ).S ∧ Tidy (m ρ) (Q ρ) ∧ ∀ s : Finset ℕ, (∀ a ∈ s, a < m ρ) → s ∈ (P ρ).S →
        s ∈ (Q ρ).S) := by
    unfold Tidy
    refine .and (PTerm.fcond hQ (.const o)) ?_
    rdef [hm, hP, hQ, Term.low]
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2, h3, h4, h5⟩ ↦ ⟨h1, h2, h3, h4, h5⟩,
    fun ⟨h1, h2, h3, h4, h5⟩ ↦ ⟨h1, h2, h3, h4, h5⟩⟩

end Definable

/-! ### Late points -/

/-- **Steps for late points.** After some countable ordinal, for each point and each neighbourhood
there is a change of the later part of `p` with a step whose new nodes over the stem put
members contained in the neighbourhood into the family. -/
theorem exists_bound_leads (hZ : Z ∈ V) (hs : IsDenseSystemIn V Z) (hf : IsFullIn V Z)
    (hA : A ∈ V) (hAs : A ⊆ finSets V) (hAi : IsKind V κ A) (hE : IsFamily (fkPoset V) A E)
    (hl : FarFam V Z κ (fkPoset V) A E)
    (hBc : ∀ y ∈ aleph1In V, ∀ m ∈ ZFSet.omega.{u}, ∀ F ∈ A,
      Near Z y m F → ZFSet.pair (ZFSet.pair y m) F ∈ B)
    (hp : RealP V p) (hpo : FCond p o) (ho : ∀ a ∈ o, a < w) (ht : Tidy w p) (i : ℕ) :
    ∃ γ ∈ aleph1In V, ∀ y ∈ aleph1In V, γ ∈ y → ∀ m ∈ ZFSet.omega.{u}, ∃ q, RealP V q ∧
      Alters o w q p ∧ ∃ d, RealP V d ∧ Leads B A E o (ZFSet.pair y m) q i w d := by
  have hEV := hE.mem
  have hsh := definable_shuns (i := κ) hZ
  obtain ⟨W, hWs, hWV, hWi, hAW⟩ := hAi.exists_superset hAs
  let S := ZFSet.pairSep (fun G F ↦ F ⊆ G) (finSets V) A
  have hS : S ∈ V := pairSep_mem (by zfdef) finSets_mem hA
  have hSm {G F : ZFSet.{u}} (hG : G ∈ finSets V) : ZFSet.pair G F ∈ S ↔ F ∈ A ∧ F ⊆ G :=
    TreePoset.pair_mem_sep.trans (and_iff_right hG)
  obtain ⟨γ, hγ, h⟩ := hf.exists_bound_tests hs (i := κ) (P := fun G ↦ G ⊆ W ∧ ∃ q, RealP V q ∧
      Alters o w q p ∧ ∃ d, RealP V d ∧ Leads S A E o G q i w d) (by
        refine .and (by zfdef) (ex_pre (.and (def_alters o (.const w) (.dp (.var 0)) (.const hp))
          (ex_pre (def_leads hS hA hEV o (.var 2) (.dp (.var 1)) (.const i) (.const w)
            (.dp (.var 0)))))))
    (fun hi ↦ ⟨W, hWi hi, fun F _ hF ↦ hF.1⟩) fun τ hτ ↦ by
      have hτV := trans tests_mem hτ
      let D (C : Pre) : Prop := ∃ F ∈ A, Shuns V Z κ τ F ∧ ZFSet.pair (cd C) F ∈ E
      have hDo : IsOpenIn V D := isOpenIn_of_isFamily hE _
      have hD : DefP V D := by
        have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
        unfold DefP
        zfdef [hsh]
        exact hc.shift
      obtain ⟨q, hq, hqp, hqD⟩ := exists_alters hD hDo (fun r t hr hrt ↦ by
        obtain ⟨x, -, hx, hxD⟩ := hl _ (cd_mem_P hr hrt) τ hτ
        obtain ⟨r', t', -, hr', -, hrt', -, rfl, hle⟩ := le_cd_iff.mp hx
        exact ⟨r', t', hr', hrt', hle, hxD⟩) hp hpo ho ht
      obtain ⟨d, w', hd, hdo, hst, -, -⟩ := exists_step (K := RealP V) (D := fun _ _ _ ↦ True)
        opClosed_realP (fun _ _ _ _ _ _ _ _ _ _ ↦ trivial)
        (fun _ _ C hC hCt ↦ ⟨C, hC, hCt, .refl C, trivial⟩) hq hqp.cond ho i i (fun _ _ ↦ True)
        fun _ _ _ N _ _ _ _ _ hn _ _ _ _ _ ↦ ⟨N, subset_rfl, hn, fun _ _ _ _ ↦ trivial⟩
      -- the new nodes over the stem
      let I (v : Finset ℕ) : Prop := v ∈ d.S ∧ (∀ a ∈ v, a < w') ∧ low w v = o ∧ v ≠ o
      have hI (v) (hv : I v) : D (above v d) := by
        obtain ⟨hvd, -, hvo, hne⟩ := hv
        obtain ⟨a, ha, hwa⟩ := exists_ge_of_ne (hvo.trans_ne hne.symm)
        have hvq := hst.sub hvd
        have hle := (hst.le.above v).trans (above_le_part ha hwa q)
        rw [hvo] at hle
        exact hDo _ _ v (hqD v ⟨hvq, hvo⟩ hne) (hd.above v) (hdo.above hvd) hle
      choose! F hFA hFτ hFE using hI
      have hfin : {v | I v}.Finite := (Finset.finite_toSet (Finset.range w').powerset).subset
        fun v hv ↦ Finset.mem_coe.mpr (Finset.mem_powerset.mpr fun a ha ↦
          Finset.mem_range.mpr (hv.2.1 a ha))
      let G := ZFSet.sep (fun x ↦ ∃ v, I v ∧ x ∈ F v) (aleph1In V)
      have hG : G ∈ finSets V := by
        refine mem_finSets.mpr ⟨ZFSet.sep_subset, ?_⟩
        refine (hfin.biUnion fun v hv ↦ (mem_finSets.mp (hAs (hFA v hv))).2).subset fun x hx ↦ ?_
        obtain ⟨-, v, hv, hx⟩ := ZFSet.mem_sep.mp hx
        exact Set.mem_biUnion (x := v) hv hx
      refine ⟨G, hG, ⟨fun x hx ↦ ?_, q, hq, hqp, d, hd, hdo, w', hst, fun v hv hvw hvo hne ↦ ?_⟩,
        shuns_of_forall fun x hx ↦ ?_⟩
      · obtain ⟨-, v, hv, hx⟩ := ZFSet.mem_sep.mp hx
        exact hAW _ (hFA v hv) hx
      · have hI' : I v := ⟨hv, hvw, hvo, hne⟩
        exact ⟨F v, hFA v hI', (hSm hG).mpr ⟨hFA v hI', fun x hx ↦ ZFSet.mem_sep.mpr
          ⟨(mem_finSets.mp (hAs (hFA v hI'))).1 hx, v, hI', hx⟩⟩, hFE v hI'⟩
      · obtain ⟨-, v, hv, hx⟩ := ZFSet.mem_sep.mp hx
        exact ⟨F v, hx, hFτ v hv⟩
  refine ⟨γ, hγ, fun y hy hγy m hm ↦ ?_⟩
  obtain ⟨G, hG, ⟨-, q, hq, hqp, d, hd, hdo, w', hst, hn⟩, hGy⟩ := h y hy hγy m hm
  refine ⟨q, hq, hqp, d, hd, hdo, w', hst, fun v hv hvw hvo hne ↦ ?_⟩
  obtain ⟨F, hF, hFG, h⟩ := hn v hv hvw hvo hne
  exact ⟨F, hF, hBc y hy m hm F hF fun x hx ↦ hGy x (((hSm hG).mp hFG).2 hx), h⟩

end TopologyByExample.Forcing.FiniteNorm
