/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Formula
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Internal.Naturals

/-!
# The sequence of stages

The transitions between the stages of the fusion are definable. Therefore the model contains a
sequence of stages which treats all tasks of a countable list.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable PPointLimit PartitionForcing
  ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ N C Ω B A e Y P D T l p p' U U' g g' H H' O : ZFSet.{u}}
  {w w' : Node} {F F' : List ℕ} {ℓ : Line.{u}}

/-- The marks of a line are arithmetical in the model. -/
theorem ar_num (hℓ : IsLine V C Ω B N ℓ) (hB : B ∈ V) (hN : N ∈ V) :
    Ar (reals V) fun q : ℕ × ℕ ↦ ℓ.num q.1 = q.2 := by
  have hV := arithClosed_reals (V := V)
  have hδ : N ∩ aleph1In V ∈ V := inter_mem hN aleph1In_mem
  have hX : Ar (reals V) fun k : ℕ ↦ ∃ j, ℓ.num j = k := by
    have : ZFSet.sep (fun k ↦ ZFSet.pair (N ∩ aleph1In V) k ∈ B) ZFSet.omega ∈ V :=
      sep_mem_of_definable (by zfdef) omega_mem
    change natSet _ ∈ V
    convert this using 1
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hz).1
      obtain ⟨k', hk', h⟩ := zfNat_mem_natSet.mp hz
      obtain rfl : k = k' := by simpa using hk'
      exact ⟨zfNat_mem_omega k, (hℓ.marks k).mpr h⟩
    · rintro ⟨hz, h⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hz
      exact zfNat_mem_natSet.mpr ⟨k, by simp, (hℓ.marks k).mp h⟩
  -- The number `k` is the mark with number `j` if there are `j` smaller marks.
  have h1 : Primrec fun q : (((((ℕ × ℕ) × Node) × ℕ) × ℕ) × ℕ) × ℕ ↦ q.1.1.1.1.2 :=
    Primrec.snd.comp (Primrec.fst.comp (Primrec.fst.comp (Primrec.fst.comp .fst)))
  have h2 : Primrec fun q : (((((ℕ × ℕ) × Node) × ℕ) × ℕ) × ℕ) × ℕ ↦ q.1.1.1.2 :=
    Primrec.snd.comp (Primrec.fst.comp (Primrec.fst.comp .fst))
  have h3 : Primrec fun q : (((((ℕ × ℕ) × Node) × ℕ) × ℕ) × ℕ) × ℕ ↦ q.1.1.2 :=
    Primrec.snd.comp (Primrec.fst.comp .fst)
  have h4 : Primrec fun q : (((((ℕ × ℕ) × Node) × ℕ) × ℕ) × ℕ) × ℕ ↦ q.1.2 := Primrec.snd.comp .fst
  have h5 : Ar (reals V) fun q : ((ℕ × ℕ) × Node) × ℕ ↦ q.2 ∈ q.1.2 :=
    .listMem hV .snd (Primrec.snd.comp .fst)
  have h6 : Ar (reals V) fun q : ((ℕ × ℕ) × Node) × ℕ ↦ (∃ j, ℓ.num j = q.2) ∧ q.2 < q.1.1.2 :=
    .and hV (hX.comp hV (f := fun q : ((ℕ × ℕ) × Node) × ℕ ↦ q.2) .snd)
      (.lt hV .snd (Primrec.snd.comp (Primrec.fst.comp .fst)))
  refine Ar.of_iff (R := fun q : ℕ × ℕ ↦ (∃ j, ℓ.num j = q.2) ∧ ∃ L : Node, L.length = q.1 ∧
    (∀ i i' a b : ℕ, i < i' → L[i]? = some a → L[i']? = some b → a < b) ∧
      ∀ m : ℕ, (m ∈ L → (∃ j, ℓ.num j = m) ∧ m < q.2) ∧ ((∃ j, ℓ.num j = m) ∧ m < q.2 → m ∈ L))
    (.and hV (hX.comp hV (f := fun q : ℕ × ℕ ↦ q.2) .snd) (.ex hV (.and hV
      (.eq hV (Primrec.list_length.comp .snd) (Primrec.fst.comp .fst)) (.and hV
        (.all hV (.all hV (.all hV (.all hV (.imp hV (.lt hV h2 h3) (.imp hV
          (.eq hV (Primrec.list_getElem?.comp h1 h2) (Primrec.option_some.comp h4)) (.imp hV
            (.eq hV (Primrec.list_getElem?.comp h1 h3) (Primrec.option_some.comp .snd))
              (.lt hV h4 .snd)))))))) (.all hV (.and hV (.imp hV h5 h6) (.imp hV h6 h5))))))) ?_
  rintro ⟨j, k⟩
  constructor
  · rintro ⟨⟨j', rfl⟩, L, hL, hs, hm⟩
    replace hm (m : ℕ) := iff_def.mpr (hm m)
    have hnd : L.Nodup := by
      refine List.nodup_iff_getElem?_ne_getElem?.mpr fun i i' hi hi' he ↦ ?_
      obtain ⟨b, hb⟩ : ∃ b, L[i']? = some b := ⟨_, List.getElem?_eq_getElem hi'⟩
      exact lt_irrefl b (hs i i' b b hi (he.trans hb) hb)
    have h5 : L.toFinset = (Finset.range j').image ℓ.num := by
      ext m
      rw [List.mem_toFinset, hm, Finset.mem_image]
      constructor
      · rintro ⟨⟨i, rfl⟩, h⟩
        exact ⟨i, Finset.mem_range.mpr (hℓ.mono.lt_iff_lt.mp h), rfl⟩
      · rintro ⟨i, hi, rfl⟩
        exact ⟨⟨i, rfl⟩, hℓ.mono (Finset.mem_range.mp hi)⟩
    have h6 := congrArg Finset.card h5
    rw [List.toFinset_card_of_nodup hnd, Finset.card_image_of_injective _ hℓ.mono.injective,
      Finset.card_range] at h6
    exact congrArg ℓ.num (hL.symm.trans h6)
  · intro h
    change ℓ.num j = k at h
    subst h
    refine ⟨⟨j, rfl⟩, (List.range j).map ℓ.num, by simp, fun i i' a b hi ha hb ↦ ?_, fun m ↦
      iff_def.mp ?_⟩
    · obtain ⟨h1, rfl⟩ := List.getElem?_eq_some_iff.mp ha
      obtain ⟨h2, rfl⟩ := List.getElem?_eq_some_iff.mp hb
      simpa using hℓ.mono hi
    · simp only [List.mem_map, List.mem_range]
      constructor
      · rintro ⟨i, hi, rfl⟩
        exact ⟨⟨i, rfl⟩, hℓ.mono hi⟩
      · rintro ⟨⟨i, rfl⟩, h⟩
        exact ⟨i, hℓ.mono.lt_iff_lt.mp h, rfl⟩

/-- The next stage after treating a task. -/
structure Next (C Ω P A e N : ZFSet.{u}) (ℓ : Line.{u}) (D T l p : ZFSet.{u}) (w : Node)
    (U H p' : ZFSet.{u}) (w' : Node) (U' g' H' : ZFSet.{u}) (F' : List ℕ) : Prop where
  /-- The new data form a stage. -/
  stage : Stage C Ω P e N ℓ p' w' U' g' (famOf H')
  /-- The states on the line contain the finite set and the marks. -/
  marks : Marks C ℓ w' F' (famOf H')
  /-- The new condition extends the old one. -/
  sub : p' ⊆ p
  /-- The new table is contained in the old one. -/
  table : U' ⊆ U
  /-- The new condition and the new table treat the task. -/
  treat : Treat P A e D T l p' F' w' U'
  /-- The line leads from the old node to the new one. -/
  leads : Leads C ℓ w (famOf H) w' F'

/-- The stages are definable. -/
theorem exists_stageF (h : ArithModel V θ N) (hP : Params N P A e) (hℓ : IsLine V C Ω B N ℓ)
    (hC : C ∈ N) (hΩ : Ω ∈ N) : ∃ R : (ℕ → ZFSet.{u}) → Prop, DefinablePred V R ∧
      ∀ p ∈ N, ∀ w : Node, ∀ U ∈ N, ∀ g ∈ N, ∀ H ∈ N, ∀ ρ : ℕ → ZFSet.{u}, ρ 0 = p → ρ 1 = nd w →
        ρ 2 = U → ρ 3 = g → ρ 4 = H → (R ρ ↔ Stage C Ω P e N ℓ p w U g (famOf H)) := by
  have hs := h.model.trans (h.stepSet_mem hC hΩ)
  have hPV := h.model.trans hP.carrier
  have hΩV := h.model.trans hΩ
  have hr := rndBinSeqs_mem (M := V)
  obtain ⟨E, hE, hEi⟩ := exists_tab hPV hs hΩV
  have h1 := definable_fam (O := lineRel C ℓ) hPV (h.model.trans hP.code) hs hΩV
    (lineRel_mem hℓ.arith)
  refine ⟨fun ρ ↦ ρ 0 ∈ P ∧ E (ρ 2) (ρ 1) (ρ 0) ∧ (∀ a ∈ ZFSet.omega.{u}, ∃ r ∈ P,
    IsCond (ρ 3) a r) ∧ FamF C Ω P e (lineRel C ℓ) (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4),
    .and (by zfdef) (.and (by zfdef [hE]) (.and (by unfold IsCond; zfdef) h1)), ?_⟩
  rintro p hp w U hU g hg H hH ρ rfl h2 rfl rfl rfl
  have hc : (∀ a ∈ ZFSet.omega.{u}, ∃ r ∈ P, IsCond (ρ 3) a r) ↔ ∀ a, cond (ρ 3) a ∈ P := by
    refine forall_mem_omega.trans (forall_congr' fun a ↦ ⟨?_, fun h ↦
      ⟨_, h, (isCond_iff (hP.sub _ h)).mpr rfl⟩⟩)
    rintro ⟨r, hr, h⟩
    exact (isCond_iff (hP.sub r hr)).mp h ▸ hr
  beta_reduce
  rw [h2, hEi, hc]
  constructor
  · rintro ⟨h3, h4, h5, h6⟩
    obtain ⟨h7, h8, h9, h10⟩ := (famF_iff hP.sub h5).mp h6
    exact ⟨hp, h3, hU, hg, ar_famOf h hH, h4, h5, h7, h8, h9, h10⟩
  · intro h3
    exact ⟨h3.cnd, h3.tab, h3.conds, (famF_iff hP.sub h3.conds).mpr
      ⟨h3.att, h3.ext, h3.pre, h3.meets⟩⟩

/-- The marks in the finite sets of a family are definable. -/
theorem exists_marksF (hℓ : IsLine V C Ω B N ℓ) (hB : B ∈ V) (hN : N ∈ V) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V R ∧
      ∀ (w F : Node) H, R (nd w) (nd F) H ↔ Marks C ℓ w F (famOf H) := by
  have hV := arithClosed_reals (V := V)
  have hO : lineRel C ℓ ∈ V := lineRel_mem hℓ.arith
  have hS : subRel ∈ V := subRel_mem
  have hw : Primrec fun q : ((Node × Node × Node) × ℕ) × ℕ ↦ q.1.1.1.length :=
    Primrec.list_length.comp (Primrec.fst.comp (Primrec.fst.comp .fst))
  have hu : Primrec fun q : ((Node × Node × Node) × ℕ) × ℕ ↦ q.1.1.2.1.length :=
    Primrec.list_length.comp (Primrec.fst.comp (Primrec.snd.comp (Primrec.fst.comp .fst)))
  have hF : Primrec fun q : ((Node × Node × Node) × ℕ) × ℕ ↦ q.1.1.2.2 :=
    Primrec.snd.comp (Primrec.snd.comp (Primrec.fst.comp .fst))
  have hj : Primrec fun q : ((Node × Node × Node) × ℕ) × ℕ ↦ q.1.2 := Primrec.snd.comp .fst
  obtain ⟨E, hE, hEi⟩ := exists_rel₃ (V := V) (E := fun w u F : Node ↦ ∀ j k : ℕ, w.length ≤ j →
    j < u.length → ℓ.num j = k → k ∈ F) (.all hV (.all hV (.imp hV (.le hV hw hj) (.imp hV
      (.lt hV hj hu) (.imp hV ((ar_num hℓ hB hN).comp hV
        (f := fun q : ((Node × Node × Node) × ℕ) × ℕ ↦ (q.1.2, q.2)) (Primrec.pair hj .snd))
          (.listMem hV .snd hF))))))
  refine ⟨fun w F H ↦ ∀ u ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ∀ F' ∈ ZFSet.omega.{u},
    ZFSet.pair u (ZFSet.pair a F') ∈ H → ZFSet.pair w u ∈ lineRel C ℓ →
      ZFSet.pair F F' ∈ subRel ∧ E w u F', by zfdef [hE], fun w F H ↦ ?_⟩
  constructor
  · intro h u s hu hwu hon
    obtain ⟨h1, h2⟩ := h _ (nd_mem_omega u) _ (zfNat_mem_omega s.1) _ (nd_mem_omega s.2) hu
      (mem_nodeRel.mpr ⟨hwu, hon⟩)
    exact ⟨mem_nodeRel.mp h1, fun j hj hju ↦ (hEi _ _ _).mp h2 j _ hj hju rfl⟩
  · intro h
    refine forall_node.mpr fun u ↦ forall_mem_omega.mpr fun a ↦ forall_node.mpr fun F' hu hO ↦ ?_
    obtain ⟨h1, h2⟩ := mem_nodeRel.mp hO
    obtain ⟨h3, h4⟩ := h u (a, F') hu h1 h2
    exact ⟨mem_nodeRel.mpr h3, (hEi _ _ _).mpr fun j k hj hju hk ↦ hk ▸ h4 j hj hju⟩

/-- Treating a task is definable. -/
theorem exists_treatF (hP : P ∈ V) (hA : A ∈ V) (he : e ∈ V) :
    ∃ R : (ℕ → ZFSet.{u}) → Prop, DefinablePred V R ∧
      ∀ ρ : ℕ → ZFSet.{u}, ∀ F w : Node, ρ 4 = nd F → ρ 5 = nd w →
        (R ρ ↔ Treat P A e (ρ 0) (ρ 1) (ρ 2) (ρ 3) F w (ρ 6)) := by
  have hV := arithClosed_reals (V := V)
  have h1 := definable_off he
  have h2 := definable_free he
  have h3 : memRel ∈ V := memRel_mem
  have hw : Primrec fun p : Node × Node × Node ↦ p.1.length := Primrec.list_length.comp .fst
  have hu : Primrec fun p : Node × Node × Node ↦ p.2.1 := Primrec.fst.comp .snd
  have hv : Primrec fun p : Node × Node × Node ↦ p.2.2 := Primrec.snd.comp .snd
  obtain ⟨E, hE, hEi⟩ := exists_rel₃ (V := V) (E := fun w v u : Node ↦ Under w.length v u)
    (ar_under hV hw hu hv)
  obtain ⟨K, hK, hKi⟩ := exists_rel₃ (V := V) (E := fun w v c : Node ↦
    encode (v.take w.length) ≤ encode c) (ar_take hV (R := fun p t ↦ encode t ≤ encode p.2.2) hw hu
      (.le hV (Primrec.encode.comp .snd) (Primrec.encode.comp (hv.comp .fst))))
  refine ⟨fun ρ ↦ OffF e (ρ 3) (ρ 4) ∧ Alm A e (ρ 2) (ρ 3) ∧ DcdF P e (ρ 6) (ρ 3) (ρ 4) (ρ 5) ∧
    (∀ s ∈ P, ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair s u ∈ ρ 6 → s ∈ ρ 0) ∧
      ∃ c ∈ ZFSet.omega.{u}, ∀ s ∈ P, ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair s u ∈ ρ 6 →
        ∃ v ∈ ZFSet.omega.{u}, E (ρ 5) v u ∧ K (ρ 5) v c ∧ ZFSet.pair s v ∈ ρ 1,
    by unfold Alm DcdF; zfdef [h1, h2, hE, hK], fun ρ F w hF hw ↦ ?_⟩
  beta_reduce
  rw [hF, hw, offF_iff, dcdF_iff]
  simp only [forall_node, PartitionTight.exists_node, hEi, hKi]
  constructor
  · rintro ⟨h1, h2, h3, h4, c, h5⟩
    exact ⟨h1, h2, h3, h4, _, h5⟩
  · rintro ⟨h1, h2, h3, h4, c, h5⟩
    obtain ⟨c, rfl⟩ := exists_encode c
    exact ⟨h1, h2, h3, h4, c, h5⟩

/-- Leading to a node is definable. -/
theorem exists_leadsF (hO : lineRel C ℓ ∈ V) :
    ∃ R : (ℕ → ZFSet.{u}) → Prop, DefinablePred V R ∧
      ∀ ρ : ℕ → ZFSet.{u}, ∀ w w' F : Node, ρ 0 = nd w → ρ 2 = nd w' → ρ 3 = nd F →
        (R ρ ↔ Leads C ℓ w (famOf (ρ 1)) w' F) := by
  have hV := arithClosed_reals (V := V)
  have h1 : nodeRel.{u} (fun w w' : Node ↦ w.length < w'.length) ∈ V := nodeRel_mem (.lt hV
    (Primrec.list_length.comp .fst) (Primrec.list_length.comp .snd))
  have h2 : nodeRel.{u} (fun w w' : Node ↦ w.length = w'.length) ∈ V := nodeRel_mem (.eq hV
    (Primrec.list_length.comp .fst) (Primrec.list_length.comp .snd))
  refine ⟨fun ρ ↦ ZFSet.pair (ρ 0) (ρ 2) ∈ lineRel C ℓ ∧
    ZFSet.pair (ρ 0) (ρ 2) ∈ nodeRel (fun w w' : Node ↦ w.length < w'.length) ∧
      ∃ v ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair v (ZFSet.pair a (ρ 3)) ∈ ρ 1 ∧
        ZFSet.pair (ρ 0) v ∈ lineRel C ℓ ∧
          ZFSet.pair v (ρ 2) ∈ nodeRel (fun w w' : Node ↦ w.length = w'.length), by zfdef,
    fun ρ w w' F hw hw' hF ↦ ?_⟩
  beta_reduce
  rw [hw, hw', hF]
  simp only [PartitionTight.exists_node, lineRel, mem_nodeRel]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3, v, a, h4, ⟨h5, h6⟩, h7⟩
    exact ⟨h1, h3, h2, v, (encode a, F), h4, h5, h6, h7, rfl⟩
  · rintro ⟨h1, h2, h3, v, ⟨a, F'⟩, h4, h5, h6, h7, rfl⟩
    obtain ⟨a, rfl⟩ := exists_encode a
    exact ⟨⟨h1, h3⟩, h2, v, a, h4, ⟨h5, h6⟩, h7⟩

/-- A stage as a single set. -/
def code (p : ZFSet.{u}) (w : Node) (U g H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair p (ZFSet.pair (nd w) (ZFSet.pair U (ZFSet.pair g H)))

/-- The code determines the stage. -/
theorem code_inj (h : code p w U g H = code p' w' U' g' H') :
    p = p' ∧ w = w' ∧ U = U' ∧ g = g' ∧ H = H' := by
  obtain ⟨h1, h⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h2, h⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h3, h⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, nd_injective h2, h3, ZFSet.pair_inj.mp h⟩

/-- A task consists of a dense open set, a positive table and an index of a row. -/
structure IsTask (V : Set ZFSet.{u}) [TransitiveModel V] (C Ω B A e Y N D T l : ZFSet.{u}) :
    Prop where
  /-- The dense set belongs to the submodel. -/
  memD : D ∈ N
  /-- The set `D` is open and dense. -/
  dense : BoundedQSet.Open (Cnd V B A e Y) rndBinSeqs D
  /-- The table belongs to the submodel. -/
  memT : T ∈ N
  /-- The table is positive. -/
  table : PosTable C Ω (Cnd V B A e Y) (codeLe V (aleph1In V) B A e Y) T rndBinSeqs []
  /-- Each condition has an extension which is paired with the root. -/
  root : ∀ s ∈ Cnd V B A e Y, ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ ZFSet.pair s' (nd []) ∈ T
  /-- The index belongs to the submodel. -/
  meml : l ∈ N
  /-- The index is a countable ordinal. -/
  index : l ∈ aleph1In V

/-- One transition as a relation between codes of stages. -/
def Trans (C Ω P A e N : ZFSet.{u}) (ℓ : Line.{u}) (t x x' y' : ZFSet.{u}) : Prop :=
  ∃ D T l p w U g H p' w' U' g' H' F', t = ZFSet.pair D (ZFSet.pair T l) ∧ x = code p w U g H ∧
    x' = code p' w' U' g' H' ∧ y' = nd F' ∧
    Next C Ω P A e N ℓ D T l p w U H p' w' U' g' H' F'

/-- The transitions are definable. -/
theorem exists_transF (h : ArithModel V θ N) (hP : Params N P A e) (hℓ : IsLine V C Ω B N ℓ)
    (hC : C ∈ N) (hΩ : Ω ∈ N) (hB : B ∈ N) {τ : ZFSet.{u}} (hτ : τ ∈ V) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      DefinablePred V (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) ∧
      ∀ n x y, x ∈ N → ∀ x' ∈ N, ∀ y', R n x y x' y' ↔
        ∃ t ∈ N, ZFSet.pair n t ∈ τ ∧ Trans C Ω P A e N ℓ t x x' y' := by
  have hN := h.model.elem.1
  have hBV := h.model.trans hB
  have hPV := h.model.trans hP.carrier
  obtain ⟨R₁, hd₁, h₁⟩ := exists_stageF h hP hℓ hC hΩ
  obtain ⟨R₂, hd₂, h₂⟩ := exists_marksF hℓ hBV hN
  obtain ⟨R₃, hd₃, h₃⟩ := exists_treatF hPV (h.model.trans hP.rows) (h.model.trans hP.code)
  obtain ⟨R₄, hd₄, h₄⟩ := exists_leadsF (lineRel_mem (V := V) hℓ.arith)
  have hm := h.model
  have hpair {a b : ZFSet.{u}} (ha : a ∈ N) (hb : b ∈ N) : ZFSet.pair a b ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 ha hb
  refine ⟨fun n x _ x' y' ↦ ∃ D ∈ N, ∃ T ∈ N, ∃ l ∈ N, ∃ p ∈ N, ∃ w ∈ ZFSet.omega.{u}, ∃ U ∈ N,
    ∃ g ∈ N, ∃ H ∈ N, ∃ p' ∈ N, ∃ w' ∈ ZFSet.omega.{u}, ∃ U' ∈ N, ∃ g' ∈ N, ∃ H' ∈ N,
      (y' ∈ ZFSet.omega ∧ ZFSet.pair n (ZFSet.pair D (ZFSet.pair T l)) ∈ τ ∧
        x = ZFSet.pair p (ZFSet.pair w (ZFSet.pair U (ZFSet.pair g H))) ∧
        x' = ZFSet.pair p' (ZFSet.pair w' (ZFSet.pair U' (ZFSet.pair g' H'))) ∧
        R₂ w' y' H' ∧ p' ⊆ p ∧ U' ⊆ U) ∧
      R₁ (fun | 0 => p' | 1 => w' | 2 => U' | 3 => g' | _ => H') ∧
      R₃ (fun | 0 => D | 1 => T | 2 => l | 3 => p' | 4 => y' | 5 => w' | _ => U') ∧
      R₄ (fun | 0 => w | 1 => H | 2 => w' | _ => y'), ?_, fun n x _ hx x' hx' y' ↦ ?_⟩
  · refine .bex' (.const hN) <| .bex' (.const hN) <| .bex' (.const hN) <| .bex' (.const hN) <|
      .bex' (.const omega_mem) <| .bex' (.const hN) <| .bex' (.const hN) <| .bex' (.const hN) <|
      .bex' (.const hN) <| .bex' (.const omega_mem) <| .bex' (.const hN) <| .bex' (.const hN) <|
      .bex' (.const hN) <| .and (by zfdef [hd₂]) <| .and ?_ <| .and ?_ ?_
    · exact (hd₁.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)).of_iff fun ρ _ ↦
        iff_of_eq (congrArg R₁ (funext fun i ↦ by rcases i with _ | _ | _ | _ | i <;> rfl))
    · exact (hd₃.reindex
        (fun | 0 => 12 | 1 => 11 | 2 => 10 | 3 => 4 | 4 => 17 | 5 => 3 | _ => 2)).of_iff fun ρ _ ↦
        iff_of_eq (congrArg R₃ (funext fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ | i <;> rfl))
    · exact (hd₄.reindex (fun | 0 => 8 | 1 => 5 | 2 => 3 | _ => 17)).of_iff fun ρ _ ↦
        iff_of_eq (congrArg R₄ (funext fun i ↦ by rcases i with _ | _ | _ | i <;> rfl))
  constructor
  · rintro ⟨D, hD, T, hT, l, hl, p, hp, w, hw, U, hU, g, hg, H, hH, p', hp', w', hw', U', hU', g',
      hg', H', hH', ⟨hy, ht, rfl, rfl, k₂, k₅, k₆⟩, k₁, k₃, k₄⟩
    obtain ⟨w, rfl⟩ := PartitionTight.exists_node.mp ⟨w, hw, rfl⟩
    obtain ⟨w', rfl⟩ := PartitionTight.exists_node.mp ⟨w', hw', rfl⟩
    obtain ⟨F, rfl⟩ := PartitionTight.exists_node.mp ⟨y', hy, rfl⟩
    exact ⟨_, hpair hD (hpair hT hl), ht, D, T, l, p, w, U, g, H, p', w', U', g', H', F, rfl, rfl,
      rfl, rfl, (h₁ p' hp' w' U' hU' g' hg' H' hH' _ rfl rfl rfl rfl rfl).mp k₁,
      (h₂ _ _ _).mp k₂, k₅, k₆, (h₃ _ F w' rfl rfl).mp k₃, (h₄ _ w w' F rfl rfl rfl).mp k₄⟩
  · rintro ⟨_, htN, ht, D, T, l, p, w, U, g, H, p', w', U', g', H', F, rfl, rfl, rfl, rfl, k⟩
    obtain ⟨hD, htN⟩ := hm.unpair htN
    obtain ⟨hT, hl⟩ := hm.unpair htN
    obtain ⟨hp, hx⟩ := hm.unpair hx
    obtain ⟨-, hx⟩ := hm.unpair hx
    obtain ⟨hU, hx⟩ := hm.unpair hx
    obtain ⟨hg, hH⟩ := hm.unpair hx
    obtain ⟨hp', hx⟩ := hm.unpair hx'
    obtain ⟨-, hx⟩ := hm.unpair hx
    obtain ⟨hU', hx⟩ := hm.unpair hx
    obtain ⟨hg', hH'⟩ := hm.unpair hx
    exact ⟨D, hD, T, hT, l, hl, p, hp, _, nd_mem_omega w, U, hU, g, hg, H, hH, p', hp', _,
      nd_mem_omega w', U', hU', g', hg', H', hH', ⟨nd_mem_omega F, ht, rfl, rfl,
        (h₂ _ _ _).mpr k.marks, k.sub, k.table⟩,
      (h₁ p' hp' w' U' hU' g' hg' H' hH' _ rfl rfl rfl rfl rfl).mpr k.stage,
      (h₃ _ F w' rfl rfl).mpr k.treat, (h₄ _ w w' F rfl rfl rfl).mpr k.leads⟩

/-- **The sequence of stages.** For each list of tasks in the model there is a sequence of stages
which treats all tasks, and the intersection of its conditions belongs to the model. -/
theorem exists_run (S : Setting V B A e Y) (h : ArithModel V θ N)
    (hP : Params N (Cnd V B A e Y) A e) (hB : B ∈ N) (hC : C ∈ N) (hΩ : Ω ∈ N)
    (hℓ : IsLine V C Ω B N ℓ) (hF : Fast C Ω ℓ (reals N)) {τ : ZFSet.{u}} (hτ : τ ∈ V)
    {D T l : ℕ → ZFSet.{u}} (hD : ∀ n, IsTask V C Ω B A e Y N (D n) (T n) (l n))
    (hτi : ∀ n t, ZFSet.pair (zfNat n) t ∈ τ ↔ t = ZFSet.pair (D n) (ZFSet.pair (T n) (l n)))
    (hs : Stage C Ω (Cnd V B A e Y) e N ℓ p w U g (famOf H)) (hH : H ∈ N) :
    ∃ (r : ℕ → ZFSet.{u}) (v : ℕ → Node) (K a G : ℕ → ZFSet.{u}) (E : ℕ → List ℕ),
      r 0 = p ∧ v 0 = w ∧ K 0 = U ∧
      (∀ n, Stage C Ω (Cnd V B A e Y) e N ℓ (r n) (v n) (K n) (a n) (famOf (G n))) ∧
      (∀ n, Next C Ω (Cnd V B A e Y) A e N ℓ (D n) (T n) (l n) (r n) (v n) (K n) (G n) (r (n + 1))
        (v (n + 1)) (K (n + 1)) (a (n + 1)) (G (n + 1)) (E (n + 1))) ∧
      ∃ q ∈ V, ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ n, s ∈ r n := by
  have hm := h.model
  have hN := hm.elem.1
  have hω := omega_mem (M := V)
  have hpair {a b : ZFSet.{u}} (ha : a ∈ N) (hb : b ∈ N) : ZFSet.pair a b ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 ha hb
  have hcode {p w U g H} (hs : Stage C Ω (Cnd V B A e Y) e N ℓ p w U g (famOf H)) (hH : H ∈ N) :
      code p w U g H ∈ N :=
    hpair hs.mem (hpair (h.nat _) (hpair hs.table (hpair hs.list hH)))
  have hcode' {p w U g H} (hs : code p w U g H ∈ N) : H ∈ N :=
    (hm.unpair (hm.unpair (hm.unpair (hm.unpair hs).2).2).2).2
  obtain ⟨R, hR, hRi⟩ := exists_transF h hP hℓ hC hΩ hB hτ
  obtain ⟨f, hf, hff, x, y, hx0, -, hfx, hstep⟩ := partial_sequence hN hω (hcode hs hH)
    ZFSet.omega_zero hR
  have hxN (n : ℕ) : x n ∈ N := by
    have := apply_mem_codomain hff (zfNat_mem_omega n)
    rw [hfx] at this
    exact (ZFSet.pair_mem_prod.mp this).1
  -- All members of the sequence are stages.
  have hnext (n : ℕ) {p w U g H} (hs : Stage C Ω (Cnd V B A e Y) e N ℓ p w U g (famOf H))
      (hx : x n = code p w U g H) : Trans C Ω (Cnd V B A e Y) A e N ℓ
        (ZFSet.pair (D n) (ZFSet.pair (T n) (l n))) (x n) (x (n + 1)) (y (n + 1)) := by
    have ht := hD n
    obtain ⟨p', w', U', g', G', F', h1, h2, h3, h4, h5, h6⟩ := hs.next S h hP hB hℓ hF ht.memD
      ht.dense ht.memT ht.table ht.root ht.meml ht.index
    have hG := famSet_mem h h1.family
    rw [← famOf_famSet.{u} G'] at h1 h2
    obtain ⟨t, -, h7, h8⟩ := (hRi _ _ _ (hxN n) _ (hxN (n + 1)) _).mp (hstep n
      ⟨_, hcode h1 hG, _, nd_mem_omega F', (hRi _ _ _ (hxN n) _ (hcode h1 hG) _).mpr
        ⟨_, hpair ht.memD (hpair ht.memT ht.meml), (hτi _ _).mpr rfl, _, _, _, p, w, U, g, H, p',
          w', U', g', _, F', rfl, hx, rfl, rfl, h1, h2, h3, h4, h5, h6⟩⟩)
    rwa [(hτi _ _).mp h7] at h8
  have hall (n : ℕ) : ∃ p w U g H, x n = code p w U g H ∧
      Stage C Ω (Cnd V B A e Y) e N ℓ p w U g (famOf H) := by
    induction n with
    | zero => exact ⟨p, w, U, g, H, hx0, hs⟩
    | succ n ih =>
      obtain ⟨p, w, U, g, H, h1, h2⟩ := ih
      obtain ⟨_, _, _, _, _, _, _, _, p', w', U', g', H', F', -, -, h3, -, h4⟩ := hnext n h2 h1
      exact ⟨p', w', U', g', H', h3, h4.stage⟩
  choose r v K a G hxc hst using hall
  have h0 := code_inj ((hxc 0).symm.trans hx0)
  have hE (n : ℕ) : ∃ F, Next C Ω (Cnd V B A e Y) A e N ℓ (D n) (T n) (l n) (r n) (v n) (K n)
      (G n) (r (n + 1)) (v (n + 1)) (K (n + 1)) (a (n + 1)) (G (n + 1)) F := by
    obtain ⟨D', T', l', p, w, U, g, H, p', w', U', g', H', F', h1, h2, h3, -, h4⟩ :=
      hnext n (hst n) (hxc n)
    obtain ⟨e1, h1⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨e2, e3⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := code_inj ((hxc n).symm.trans h2)
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := code_inj ((hxc (n + 1)).symm.trans h3)
    rw [e1, e2, e3]
    exact ⟨F', h4⟩
  choose E hE using hE
  refine ⟨r, v, K, a, G, fun n ↦ E (n - 1), h0.1, h0.2.1, h0.2.2.1, hst, hE,
    ZFSet.sep (fun s ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ c ∈ N, ∀ d ∈ N, ∀ y ∈ ZFSet.omega.{u},
      ZFSet.pair n (ZFSet.pair (ZFSet.pair c d) y) ∈ f → s ∈ c) rndBinSeqs,
    sep_mem_of_definable (by zfdef) rndBinSeqs_mem, fun s ↦ ?_⟩
  rw [ZFSet.mem_sep]
  have hfn := isFunction_of_isFunc hff
  have hfp (n : ℕ) : ZFSet.pair (zfNat n) (ZFSet.pair (x n) (y n)) ∈ f :=
    hfx n ▸ pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  refine and_congr_right fun _ ↦ ⟨fun h n ↦ ?_, fun h n hn c _ d _ z _ hz ↦ ?_⟩
  · have h1 := hfp n
    have h2 := hxN n
    rw [hxc n] at h1 h2
    obtain ⟨h3, h4⟩ := hm.unpair h2
    exact h _ (zfNat_mem_omega n) _ h3 _ h4 _ (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp
      (hff.1 h1)).2).2 h1
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have h1 := (ZFSet.pair_inj.mp (hfn.2 _ _ _ hz (hfp n))).1
    rw [hxc n] at h1
    rw [(ZFSet.pair_inj.mp h1).1]
    exact h n

end TopologyByExample.Forcing.PartitionQSet
