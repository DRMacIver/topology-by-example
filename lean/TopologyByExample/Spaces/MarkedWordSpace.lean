/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.Topology.Metrizable.Basic

/-!
# A submetrizable pseudonormal space that is not countably metacompact

Nyikos asks for such a space in Classic Problem VII, Related Problem (1), part D,
in E. Pearl (ed.), *Problems from Topology Proceedings* (2003), p. 82 (PDF page 88).

Take infinite words on an alphabet of size κ = ℵω. Some letters are markers, each
with a natural number as tag and an arbitrary letter as payload. A word containing
every tag is isolated. From these words we decode a list of other words by reading
the payloads at the first occurrences of the tags, using a pairing function.

A remaining word x has a neighborhood which, besides x, contains just the isolated
words that agree with x on a prescribed finite prefix, list x, and avoid listing a
prescribed countable set of other words. These exclusions give pseudonormality.
The initial-segment requirement gives submetrizability.

The words missing a tag form a closed discrete set. Filter them by the first missing
tag. To defeat proposed open enlargements of these tails, choose a word at each
level while writing the isolated word that will belong to every enlargement. The
inequality κ < κ^ℵ₀ leaves room after any prescribed prefix to avoid conflicts with
previous choices and keep every prefix available for future choices.

## Main declarations

* `TopologyByExample.MarkedWordSpace`: the space of marked words.
* `TopologyByExample.MarkedWordSpace.instSubmetrizableSpace`,
  `TopologyByExample.MarkedWordSpace.instPseudonormalSpace`: it is submetrizable and pseudonormal.
* `TopologyByExample.MarkedWordSpace.not_countablyMetacompactSpace`: it is not countably
  metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Cardinal Set Function
open scoped Ordinal

namespace TopologyByExample.MarkedWordSpace

private abbrev κ : Cardinal.{0} := ℵ_ ω
/-- The alphabet `ℕ × κ`, where `κ = ℵ_ω`; its size is `κ`. -/
abbrev Letter := ℕ × (ℵ_ ω : Cardinal.{0}).ord.ToType

/-- Infinite words on the alphabet `Letter`. -/
abbrev Word := ℕ → Letter

private theorem infκ : ℵ₀ ≤ κ := aleph0_le_aleph _
private theorem uncountκ : ℵ₀ < κ := aleph0_lt_aleph.mpr Ordinal.omega0_pos

private theorem union_small {ι : Type} (U : ι → Set Word) (hi : #ι ≤ κ)
    (hu : ∀ i, #(U i) ≤ κ) : #(⋃ i, U i) ≤ κ := by
  exact (mk_iUnion_le U).trans ((mul_le_mul' hi (ciSup_le' hu)).trans_eq (mul_eq_self infκ))

private theorem remove_small {R S : Set Word} (hr : κ < #R) (hs : #S ≤ κ) :
    κ < #↥(R \ S) := by
  by_contra! h
  have hsub : R ⊆ (R \ S) ∪ S := by grind
  exact hr.not_ge ((mk_le_mk_of_subset hsub).trans
    ((mk_union_le _ _).trans ((add_le_add h hs).trans_eq (add_eq_self infκ))))

private def mark (n : ℕ) (v : Letter) : Letter := (Nat.pair n v.1 + 1, v.2)

private theorem mark_inj {i j : ℕ} {u v : Letter} (he : mark i u = mark j v) :
    i = j ∧ u = v := by
  have hp : Nat.pair i u.1 = Nat.pair j v.1 := Nat.succ.inj (congrArg Prod.fst he)
  have hp' := congrArg Nat.unpair hp
  rw [Nat.unpair_pair, Nat.unpair_pair] at hp'
  have hs := congrArg Prod.snd he
  exact ⟨congrArg Prod.fst hp', Prod.ext (congrArg Prod.snd hp') hs⟩

private def tag (x : Word) (n : ℕ) := ∃ i v, x i = mark n v
private def upper (x : Word) := ∃ n, ¬ tag x n

private def read (x : Word) (n : ℕ) : Letter := by
  classical
  exact if h : tag x n then
    (Nat.find_spec (show ∃ i, ∃ v, x i = mark n v from h)).choose else x 0

private theorem read_eq {x : Word} {n k : ℕ} {v : Letter} (he : x k = mark n v)
    (hprev : ∀ i < k, ∀ w, x i ≠ mark n w) : read x n = v := by
  classical
  have ht : tag x n := ⟨k, v, he⟩
  unfold read
  rw [dite_eq_left ht]
  have h : ∃ i, ∃ w, x i = mark n w := ht
  have hk : Nat.find h = k := by
    apply le_antisymm (Nat.find_min' h ⟨v, he⟩)
    by_contra! hlt
    obtain ⟨w, hw⟩ := Nat.find_spec h
    exact hprev _ hlt w hw
  have hv := (Nat.find_spec h).choose_spec
  exact (mark_inj (hv.symm.trans ((congrArg x hk).trans he))).2

private def decoded (d : Word) (i : ℕ) : Word := fun j ↦ read d (Nat.pair i j)

private def near (x : Word) (k : ℕ) (E : Set Word) (d : Word) : Prop :=
  ¬ upper d ∧ (∀ i < k, d i = x i) ∧ x ∈ range (decoded d) ∧ Disjoint (range (decoded d)) E

/-- The topology of the space of marked words, on the type of words: a set is open when every
incomplete word in it has a basic neighbourhood inside it. -/
@[instance_reducible] def space : TopologicalSpace Word where
  IsOpen U := ∀ x ∈ U, upper x → ∃ k E, E.Countable ∧ x ∉ E ∧ ∀ d, near x k E d → d ∈ U
  isOpen_univ x _ _ := ⟨0, ∅, countable_empty, notMem_empty _, fun _ _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    rintro x ⟨hx, hy⟩ h
    obtain ⟨k, E, he, hxe, hU⟩ := hu x hx h
    obtain ⟨l, F, hf, hxf, hV⟩ := hv x hy h
    refine ⟨max k l, E ∪ F, he.union hf, fun he ↦ he.elim hxe hxf, ?_⟩
    rintro d ⟨hd, ha, hr, hn⟩
    exact ⟨hU d ⟨hd, fun i hi ↦ ha i (hi.trans_le (le_max_left _ _)), hr,
        hn.mono_right subset_union_left⟩,
      hV d ⟨hd, fun i hi ↦ ha i (hi.trans_le (le_max_right _ _)), hr,
        hn.mono_right subset_union_right⟩⟩
  isOpen_sUnion S hS := by
    intro x hx h
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨k, E, he, hxe, hU⟩ := hS U hu x hxu h
    exact ⟨k, E, he, hxe, fun d hd ↦ mem_sUnion_of_mem (hU d hd) hu⟩

private theorem submetric : @SubmetrizableSpace Word space := by
  let _ : TopologicalSpace Letter := ⊥
  let _ : DiscreteTopology Letter := ⟨rfl⟩
  refine @SubmetrizableSpace.mk Word space
    ⟨(inferInstance : TopologicalSpace Word), ?_, inferInstance⟩
  intro U hu x hx _
  obtain ⟨s, V, hV, hs⟩ := isOpen_pi_iff.mp hu x hx
  obtain ⟨k, hk⟩ := s.finite_toSet.bddAbove
  refine ⟨k + 1, ∅, countable_empty, notMem_empty _, ?_⟩
  intro d hd
  apply hs
  intro i hi
  rw [hd.2.1 i (Nat.lt_succ_of_le (hk hi))]
  exact (hV i hi).2

/-- Enlarge C only by isolated words listing a member of C. At each point outside C,
we can exclude all those words by a single countable restriction. -/
private theorem separate (C K : Set Word) (hc : @IsClosed Word space C)
    (hk : @IsClosed Word space K) (hcount : C.Countable) (hdisj : Disjoint C K) :
    ∃ U V : Set Word, @IsOpen Word space U ∧ @IsOpen Word space V ∧
      C ⊆ U ∧ K ⊆ V ∧ Disjoint U V := by
  let : TopologicalSpace Word := space
  let U : Set Word := C ∪ {d | ¬ upper d ∧ d ∉ K ∧ (range (decoded d) ∩ C).Nonempty}
  refine ⟨U, Uᶜ, ?_, ?_, subset_union_left, ?_, disjoint_compl_right⟩
  · intro x hx hu
    have hxc : x ∈ C := hx.resolve_right fun h ↦ h.1 hu
    obtain ⟨k, E, he, hxe, hk'⟩ := hk.isOpen_compl x (disjoint_left.mp hdisj hxc) hu
    exact ⟨k, E, he, hxe, fun d hd ↦ Or.inr ⟨hd.1, hk' d hd, x, hd.2.2.1, hxc⟩⟩
  · intro x hx hu
    have hxc : x ∉ C := fun h ↦ hx (Or.inl h)
    obtain ⟨k, E, he, _, hc'⟩ := hc.isOpen_compl x hxc hu
    refine ⟨k, E ∪ C, he.union hcount, ?_, ?_⟩
    · exact fun h ↦ h.elim (by assumption) hxc
    · rintro d ⟨hd, ha, hr, hn⟩ (hdc | ⟨_, _, y, hy, hyc⟩)
      · exact hc' d ⟨hd, ha, hr, hn.mono_right subset_union_left⟩ hdc
      · exact disjoint_left.mp hn hy (Or.inr hyc)
  · rintro x hx (h | h)
    · exact disjoint_left.mp hdisj h hx
    · exact h.2.1 hx

private def starts (p : List Letter) (x : Word) := ∀ i (hi : i < p.length), x i = p[i]

private def pool (p : List Letter) : Set Word :=
  {x | starts p x ∧ ∀ i ≥ p.length, (x i).1 = 0}

/-- After a fixed prefix, arbitrary unmarked tails already give κ^ℵ₀ choices. -/
private theorem pool_large (p : List Letter) : κ < #(pool p) := by
  let f (g : ℕ → κ.ord.ToType) (i : ℕ) : Letter :=
    if h : i < p.length then p[i] else (0, g (i - p.length))
  have hf (g : ℕ → κ.ord.ToType) : f g ∈ pool p :=
    ⟨fun i hi ↦ by simp [f, hi], fun i hi ↦ by simp [f, not_lt.mpr hi]⟩
  let F (g : ℕ → κ.ord.ToType) : pool p := ⟨f g, hf g⟩
  have hinj : Injective F := by
    intro g h he
    funext i
    have eq : f g (p.length + i) = f h (p.length + i) :=
      congrFun (congrArg Subtype.val he) _
    simpa [f] using eq
  refine lt_of_lt_of_le ?_ (mk_le_of_injective hinj)
  rw [mk_arrow, mk_nat, mk_ord_toType]
  have h := lt_power_cof_ord infκ
  simpa only [κ, ord_aleph, Ordinal.cof_omega Ordinal.isSuccLimit_omega0,
    Ordinal.cof_omega0, lift_id] using h

private def bad (E : Word → Set Word) (R : Set Word) : Set Word :=
  {z | #↥{x ∈ R | z ∉ E x} ≤ κ}

/-- An uncountable list of bad words would give an uncountable forbidden set at one
point, since even ℵ₁ exceptional sets together have size at most κ. -/
private theorem bad_countable {E : Word → Set Word} (he : ∀ x, (E x).Countable)
    {R : Set Word} (hr : κ < #R) : (bad E R).Countable := by
  by_contra hn
  have hle : ℵ₁ ≤ #(bad E R) := aleph_one_le_iff.mpr
    (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hn))
  let I := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hi : #I = ℵ₁ := mk_ord_toType _
  obtain ⟨e⟩ := (le_def I (bad E R)).mp (hi.le.trans hle)
  let S (i : I) := {x ∈ R | (e i).val ∉ E x}
  have hs := union_small S (hi.le.trans (aleph_one_le_iff.mpr uncountκ))
    (fun i ↦ (e i).property)
  obtain ⟨x, hx, hout⟩ := not_subset.mp (show ¬ R ⊆ ⋃ i, S i from
    fun h ↦ hr.not_ge ((mk_le_mk_of_subset h).trans hs))
  have hall (i : I) : (e i).val ∈ E x := by
    by_contra h
    exact hout (mem_iUnion.mpr ⟨i, hx, h⟩)
  let j (i : I) : E x := ⟨(e i).val, hall i⟩
  have hj : Injective j := by
    intro a b h
    have eq := congrArg Subtype.val h
    exact e.injective (Subtype.ext eq)
  exact aleph0_lt_aleph_one.not_ge
    (hi.ge.trans ((mk_le_of_injective hj).trans (le_aleph0_iff_set_countable.mpr (he x))))

private def compatible (E : Word → Set Word) (x y : Word) := x ∉ E y ∧ y ∉ E x

private def viable (E : Word → Set Word) (n : ℕ) (r : ℕ → Word) (p : List Letter) :=
  {x ∈ pool p | ∀ i < n, compatible E x (r i)}

private structure Stage (E : Word → Set Word) (n : ℕ) where
  p : List Letter
  r : ℕ → Word
  large : ∀ q, κ < #(viable E n r q)

/-- There are at most κ prefixes. Avoid their bad words simultaneously, then
remove the chosen word's countable exclusion list from each remaining pool. -/
private theorem pick {E : Word → Set Word} (he : ∀ x, (E x).Countable)
    {n : ℕ} (s : Stage E n) :
    ∃ x ∈ viable E n s.r s.p, ∀ q, κ < #(viable E (n + 1) (update s.r n x) q) := by
  let B (q : List Letter) := bad E (viable E n s.r q)
  have hp : #(List Letter) ≤ κ := by
    apply (mk_list_le_max _).trans
    refine max_le infκ ?_
    rw [Letter, mk_prod, mk_nat, mk_ord_toType, lift_id, lift_id]
    exact (mul_le_mul' infκ le_rfl).trans_eq (mul_eq_self infκ)
  have hb := union_small B hp fun q ↦
    (le_aleph0_iff_set_countable.mpr (bad_countable he (s.large q))).trans infκ
  obtain ⟨x, hx, hout⟩ := not_subset.mp (show ¬ viable E n s.r s.p ⊆ ⋃ q, B q from
    fun h ↦ (s.large _).not_ge ((mk_le_mk_of_subset h).trans hb))
  refine ⟨x, hx, fun q ↦ ?_⟩
  have hq : κ < #↥{y ∈ viable E n s.r q | x ∉ E y} :=
    lt_of_not_ge fun h ↦ hout (mem_iUnion.mpr ⟨q, h⟩)
  apply lt_of_lt_of_le (remove_small hq ((le_aleph0_iff_set_countable.mpr (he x)).trans infκ))
  apply mk_le_mk_of_subset
  rintro y ⟨⟨⟨hy, ha⟩, hxy⟩, hyx⟩
  refine ⟨hy, fun i hi ↦ ?_⟩
  rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hl | rfl
  · rw [update_of_ne hl.ne]
    exact ha i hl
  · rw [update_self]
    exact ⟨hyx, hxy⟩

private def put (x : Word) (k n : ℕ) (v : Letter) :=
  List.ofFn fun i : Fin (k + 1) ↦ if i.val < k then x i else mark n v

private theorem put_length (x : Word) (k n : ℕ) (v : Letter) :
    (put x k n v).length = k + 1 := List.length_ofFn

private theorem put_spec {x : Word} {k n : ℕ} {v : Letter} {z : Word}
    (h : starts (put x k n v) z) :
    (∀ i < k, z i = x i) ∧ z k = mark n v := by
  constructor
  · intro i hi
    have hi' : i < (put x k n v).length := by rw [put_length]; omega
    simpa only [put, List.getElem_ofFn, ite_eq_left hi] using h i hi'
  · have hk : k < (put x k n v).length := by rw [put_length]; omega
    simpa only [put, List.getElem_ofFn, lt_self_iff_false, ite_false] using h k hk

private theorem exists_choices (L : Word → ℕ) (E : Word → Set Word)
    (he : ∀ x, (E x).Countable) (hx : ∀ x, x ∉ E x) :
    ∃ (x : ℕ → Word) (d : Word), ¬ upper d ∧
      (∀ n, ¬ tag (x n) n ∧ (∀ i < n, tag (x n) i)) ∧
      (∀ n, near (x n) (L (x n)) (E (x n)) d) := by
  classical
  have : Nonempty κ.ord.ToType := mk_ne_zero_iff.mp (by
    rw [mk_ord_toType]
    exact (aleph0_pos.trans_le infκ).ne')
  let init : Stage E 0 :=
    ⟨[], fun _ _ ↦ (0, Classical.arbitrary _), fun q ↦
      (pool_large q).trans_le (mk_le_mk_of_subset fun _ h ↦ ⟨h, by simp⟩)⟩
  let xOf {n} (s : Stage E n) := (pick he s).choose
  let kOf {n} (s : Stage E n) := max s.p.length (L (xOf s))
  -- Agree with the chosen word through the required prefix. Then write the next
  -- payload, which depends only on a word that has already been chosen.
  let next {n} (s : Stage E n) : Stage E (n + 1) :=
    let r := update s.r n (xOf s)
    ⟨put (xOf s) (kOf s) n (r (Nat.unpair n).1 (Nat.unpair n).2), r,
      (pick he s).choose_spec.2⟩
  let s (n : ℕ) : Stage E n := Nat.rec init (fun _ ↦ next) n
  let x (n : ℕ) := xOf (s n)
  let k (n : ℕ) := kOf (s n)
  have hpool (n : ℕ) : x n ∈ pool (s n).p := (pick he (s n)).choose_spec.1.1
  have hupdate (n : ℕ) : (s (n + 1)).r = update (s n).r n (x n) := rfl
  have hprior (i n : ℕ) (hi : i < n) : (s n).r i = x i := by
    induction n with
    | zero => omega
    | succ n ih =>
      rw [hupdate]
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hl | rfl
      · rw [update_of_ne hl.ne, ih hl]
      · rw [update_self]
  have haway (i n : ℕ) (hi : i < n) : compatible E (x n) (x i) := by
    rw [← hprior i n hi]
    exact (pick he (s n)).choose_spec.1.2 i hi
  have hfree (n i : ℕ) : x i ∉ E (x n) := by
    rcases lt_trichotomy i n with h | rfl | h
    · exact (haway i n h).2
    · exact hx _
    · exact (haway n i h).1
  have hlen (n : ℕ) : (s (n + 1)).p.length = k n + 1 := put_length _ _ _ _
  have hle (n : ℕ) : (s n).p.length ≤ k n := le_max_left _ _
  have hgrow : StrictMono k := strictMono_nat_of_lt_succ (fun n ↦ by
    have h := hle (n + 1)
    rw [hlen] at h
    exact h)
  have hstep (n : ℕ) : (∀ i < k n, x (n + 1) i = x n i) ∧
      x (n + 1) (k n) = mark n (x (Nat.unpair n).1 (Nat.unpair n).2) := by
    have hu : (Nat.unpair n).1 ≤ n := by
      simpa using Nat.left_le_pair (Nat.unpair n).1 (Nat.unpair n).2
    rw [← hprior (Nat.unpair n).1 (n + 1) (Nat.lt_succ_of_le hu)]
    exact put_spec (x := x n) (k := k n) (hpool (n + 1)).1
  -- The chosen word has no markers beyond those already written into the prefix.
  have hno (n : ℕ) : ∀ m ≥ n, ¬ tag (x n) m := by
    induction n with
    | zero =>
      rintro m _ ⟨i, v, hv⟩
      have h := (hpool 0).2 i (Nat.zero_le _)
      rw [hv] at h
      exact Nat.succ_ne_zero _ h
    | succ n ih =>
      rintro m hm ⟨i, v, hv⟩
      rcases lt_trichotomy i (k n) with hl | rfl | hg
      · exact ih m (by omega) ⟨i, v, ((hstep n).1 i hl).symm.trans hv⟩
      · have heq := (mark_inj ((hstep n).2.symm.trans hv)).1
        omega
      · have h := (hpool (n + 1)).2 i (by rw [hlen]; omega)
        rw [hv] at h
        exact Nat.succ_ne_zero _ h
  have hagree (m n : ℕ) (hm : m ≤ n) (i : ℕ) (hi : i < k m) : x n i = x m i := by
    induction n, hm using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact ((hstep n).1 i (hi.trans_le (hgrow.monotone hn))).trans ih
  -- Every position i has stabilized by stage i + 1.
  let d : Word := fun i ↦ x (i + 1) i
  have hd (n i : ℕ) (hi : i < k n) : d i = x n i := by
    have hi' := (Nat.lt_succ_self i).trans_le (hgrow.id_le (i + 1))
    rcases le_total n (i + 1) with h | h
    · exact hagree n _ h i hi
    · exact (hagree _ n h i hi').symm
  have hmark (n : ℕ) : d (k n) = mark n (x (Nat.unpair n).1 (Nat.unpair n).2) :=
    (hd (n + 1) _ (hgrow (Nat.lt_succ_self n))).trans (hstep n).2
  have hread (n : ℕ) : read d n = x (Nat.unpair n).1 (Nat.unpair n).2 := by
    apply read_eq (hmark n)
    intro i hi v hv
    exact hno n n le_rfl ⟨i, v, (hd n i hi).symm.trans hv⟩
  have hdecode : decoded d = x := by
    funext i j
    simpa only [Nat.unpair_pair, decoded] using hread (Nat.pair i j)
  have hd' : ¬ upper d := by
    rintro ⟨n, hn⟩
    exact hn ⟨k n, _, hmark n⟩
  refine ⟨x, d, hd', ?_, ?_⟩
  · intro n
    refine ⟨hno n n le_rfl, fun i hi ↦ ⟨k i, x (Nat.unpair i).1 (Nat.unpair i).2, ?_⟩⟩
    exact (hd n _ (hgrow hi)).symm.trans (hmark i)
  · intro n
    have hl : L (x n) ≤ k n := le_max_right _ _
    refine ⟨hd', fun i hi ↦ hd n i (hi.trans_le hl), ?_, ?_⟩
    · rw [hdecode]
      exact mem_range_self _
    · rw [hdecode]
      exact disjoint_left.mpr (by rintro _ ⟨i, rfl⟩; exact hfree n i)

private theorem fails : ¬ @CountablyMetacompactSpace Word space := by
  classical
  let : TopologicalSpace Word := space
  intro h
  let F (n : ℕ) : Set Word := {x | upper x ∧ ∀ i < n, tag x i}
  have hc (n : ℕ) : IsClosed (F n) := by
    apply isOpen_compl_iff.mp
    intro x _ _
    exact ⟨0, ∅, countable_empty, notMem_empty _, fun d hd hmem ↦ hd.1 hmem.1⟩
  have hm : Antitone F := fun _ _ h _ hx ↦
    ⟨hx.1, fun i hi ↦ hx.2 i (hi.trans_le h)⟩
  have hn : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨n, hh⟩ := (mem_iInter.mp hx 0).1
    exact hh ((mem_iInter.mp hx (n + 1)).2 n (Nat.lt_succ_self _))
  obtain ⟨U, ho, hsub, hempty⟩ := exists_open_supersets_of_countablyMetacompactSpace F hc hm hn
  have hex (x : Word) : ∃ k E, (E : Set Word).Countable ∧ x ∉ E ∧
      ∀ n, x ∈ F n → ¬ tag x n → ∀ d, near x k E d → d ∈ U n := by
    by_cases hx : upper x
    · have h' : ∃ n, ¬ tag x n := hx
      let j := Nat.find h'
      have hj : x ∈ F j :=
        ⟨hx, fun i hi ↦ by_contra fun hi' ↦ (Nat.find_min h' hi) hi'⟩
      obtain ⟨k, E, he, hxe, hh⟩ := ho j x (hsub j hj) hx
      refine ⟨k, E, he, hxe, ?_⟩
      intro n hxn hn
      have heq : j = n := le_antisymm (Nat.find_min' h' hn)
        (le_of_not_gt fun h ↦ Nat.find_spec h' (hxn.2 j h))
      exact heq ▸ hh
    · exact ⟨0, ∅, countable_empty, notMem_empty _, fun _ h ↦ absurd h.1 hx⟩
  choose L E he hx hu using hex
  obtain ⟨x, d, _, hlevel, hnear⟩ := exists_choices L E he hx
  have hd : d ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n ↦ ?_
    have hl := hlevel n
    exact hu (x n) n ⟨⟨n, hl.1⟩, hl.2⟩ hl.1 d (hnear n)
  exact notMem_empty d (hempty ▸ hd)

end MarkedWordSpace

/-- The space of marked words: infinite words `ℕ → ℕ × κ` on an alphabet of size `κ = ℵ_ω`.
A word in which every tag `n` occurs as a marker is isolated; every other word `x` has as basic
neighbourhoods the sets consisting of `x` and the isolated words that agree with `x` on a given
finite prefix, list `x` among their decoded words, and list no word of a given countable set
avoiding `x`. It is submetrizable and pseudonormal but not countably metacompact. -/
@[expose] def MarkedWordSpace : Type := MarkedWordSpace.Word

namespace MarkedWordSpace

instance : TopologicalSpace MarkedWordSpace := space

/-- The space of marked words is submetrizable: its topology refines the product topology of
`ℕ → ℕ × κ` with the discrete alphabet. -/
instance instSubmetrizableSpace : SubmetrizableSpace MarkedWordSpace := submetric

/-- The space of marked words is pseudonormal: a countable closed set and a disjoint closed set
have disjoint neighbourhoods. -/
instance instPseudonormalSpace : PseudonormalSpace MarkedWordSpace :=
  ⟨@fun s t hs hsc htc hd ↦ separate s t hsc htc hs hd⟩

/-- The space of marked words is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace MarkedWordSpace := fails

end TopologyByExample.MarkedWordSpace
