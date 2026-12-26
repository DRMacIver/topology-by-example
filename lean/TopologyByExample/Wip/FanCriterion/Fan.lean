/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Fusion
import all TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector

/-!
# Fans of interpretations

Let `A` be a set. We consider names for functions on the set of finite sequences in `A` whose
values, at each sequence, are taken from a finite set of finite sets. A *fan* below a condition
consists of a point `z` in its tree and of a function on the finite sequences, such that for each
finite sequence `t` there is a stronger condition in a part of the tree which leaves `z` after the
length of `t`, and this condition decides the name at all initial segments of `t`, with the values
of the function.

We prove that there are fans for two names below each condition, and that the point can be chosen
outside the sets which were promised to avoid another point. The conditions are taken from a set
`E`, a *stock* of conditions; this serves both the perfect trees with promises and Sacks forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B E F F₀ F' H K L S T T₀ T' W X X' Y Z Φ Ψ c i j k n r s t w z z₀ : ZFSet.{u}}

/-- A stock of conditions: it is closed under cones and under unions of families, and each
condition has a branch which avoids given promised sets. -/
structure Stock (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) : Prop where
  mem : E ∈ V
  sub : ∀ c ∈ E, c ∈ (promisePoset V).P
  cone : ∀ {T F}, ZFSet.pair T F ∈ E → ∀ t ∈ T, ZFSet.pair (sacksSubtree T t) F ∈ E
  union : ∀ {T F T' F'}, ZFSet.pair T F ∈ E → ZFSet.pair T' F' ∈ E →
    (promisePoset V).Le (ZFSet.pair T' F') (ZFSet.pair T F) → ZFSet.pair T' (F ∪ F') ∈ E
  point : ∀ {T F}, ZFSet.pair T F ∈ E → ∀ z₀ ∈ V, IsPoint z₀ → ∃ T' F' z, z ∈ V ∧
    ZFSet.pair T' F' ∈ E ∧ T' ⊆ T ∧ F ⊆ F' ∧ IsPoint z ∧ Branch T' z ∧
      ∀ b ∈ F, Branch b z₀ → ¬Branch b z

/-- The widths of sequences of finite sets. A member `(j, (t, X))` of `W` says that the set `X`, a
member of `B`, has width `j` at the finite sequence `t`. For each `t` and `j` there are finitely
many such sets. The set `K` consists of marked sequences. The union of sets of one width which are
indexed by the marked initial segments of `t` has the next width. -/
structure Widths (V : Set ZFSet.{u}) [TransitiveModel V] (A B K W : ZFSet.{u}) : Prop where
  base : A ∈ V
  values : B ∈ V
  marks : K ∈ V
  marks_sub : K ⊆ finSeqs A
  mem : W ∈ V
  sub : ∀ w ∈ W, ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs A, ∃ X ∈ B, w = ZFSet.pair j (ZFSet.pair t X)
  finite : ∀ j t, {X | ZFSet.pair j (ZFSet.pair t X) ∈ W}.Finite
  mono : ∀ {j t X}, ZFSet.pair j (ZFSet.pair t X) ∈ W → ZFSet.pair (insert j j) (ZFSet.pair t X) ∈ W
  union : ∀ {j t X X'}, ZFSet.pair j (ZFSet.pair t X) ∈ W → ZFSet.pair j (ZFSet.pair t X') ∈ W →
    ZFSet.pair (insert j j) (ZFSet.pair t (X ∪ X')) ∈ W
  sum : ∀ j ∈ ZFSet.omega.{u}, ∀ t ∈ finSeqs A, ∀ U ∈ V, ∀ f : ZFSet.{u} → ZFSet.{u},
    (∀ s ∈ K, s ⊆ t → ZFSet.pair j (ZFSet.pair t (f s)) ∈ W) →
    (∀ a, a ∈ U ↔ ∃ s ∈ K, s ⊆ t ∧ a ∈ f s) → ZFSet.pair (insert j j) (ZFSet.pair t U) ∈ W
  dense : ∀ s ∈ finSeqs A, ∀ n ∈ ZFSet.omega.{u}, ∃ t ∈ K, t ∈ finSeqs A ∧ s ⊆ t ∧ n ⊆ dom t

/-- The set `Y` is a name, over the conditions in `E`, for a function on the finite sequences in `A`
whose values have the width `j`. -/
structure Name (V : Set ZFSet.{u}) [TransitiveModel V] (E A W j Y : ZFSet.{u}) : Prop where
  sub : ∀ w ∈ Y, ∃ r ∈ E, ∃ t ∈ finSeqs A, ∃ X, w = ZFSet.pair r (ZFSet.pair t X)
  width : ∀ {r t X}, ZFSet.pair r (ZFSet.pair t X) ∈ Y → ZFSet.pair j (ZFSet.pair t X) ∈ W
  dense : ∀ r ∈ E, ∀ t ∈ finSeqs A, ∃ r' ∈ E, (promisePoset V).Le r' r ∧
    ∃ X, ZFSet.pair r' (ZFSet.pair t X) ∈ Y
  down : ∀ {r r' t X}, ZFSet.pair r (ZFSet.pair t X) ∈ Y → r' ∈ E → (promisePoset V).Le r' r →
    ZFSet.pair r' (ZFSet.pair t X) ∈ Y
  unique : ∀ {r t X X'}, ZFSet.pair r (ZFSet.pair t X) ∈ Y → ZFSet.pair r (ZFSet.pair t X') ∈ Y →
    X = X'

/-- The tree `S` lies in a part of `T` which leaves `z` after the length `n`. -/
def Off (T z n S : ZFSet.{u}) : Prop := S ⊆ T ∧ ∃ u ∈ T, ¬u ⊆ z ∧ (∀ v ∈ S, v ⊆ u ∨ u ⊆ v) ∧
  ∀ s ∈ rndBinSeqs.{u}, s ⊆ z → dom s ⊆ n → s ⊆ u

/-- The condition `r` decides the names `Y` and `Z` at `s` with the values of `Ψ` and `Φ`. -/
def Decides (Y Z Ψ Φ r s : ZFSet.{u}) : Prop :=
  (∃ X, ZFSet.pair s X ∈ Ψ ∧ ZFSet.pair r (ZFSet.pair s X) ∈ Y) ∧
    ∃ X, ZFSet.pair s X ∈ Φ ∧ ZFSet.pair r (ZFSet.pair s X) ∈ Z

/-- A fan for the names `Y` and `Z` below the condition `(T, F)`, with the point `z` and with the
functions `Ψ` and `Φ`. -/
structure Fan (V : Set ZFSet.{u}) [TransitiveModel V] (E A Y Z T F z Ψ Φ : ZFSet.{u}) : Prop where
  cond : ZFSet.pair T F ∈ E
  curve : z ∈ V
  point : IsPoint z
  branch : Branch T z
  func : ∀ {t X X'}, ZFSet.pair t X ∈ Ψ → ZFSet.pair t X' ∈ Ψ → X = X'
  func' : ∀ {t X X'}, ZFSet.pair t X ∈ Φ → ZFSet.pair t X' ∈ Φ → X = X'
  sub : ∀ w ∈ Ψ, ∃ t ∈ finSeqs A, ∃ X, w = ZFSet.pair t X
  sub' : ∀ w ∈ Φ, ∃ t ∈ finSeqs A, ∃ X, w = ZFSet.pair t X
  decides : ∀ t ∈ finSeqs A, ∃ S H, ZFSet.pair S H ∈ E ∧ F ⊆ H ∧ Off T z (dom t) S ∧
    ∀ s ∈ finSeqs A, s ⊆ t → Decides Y Z Ψ Φ (ZFSet.pair S H) s

/-! ### The stocks -/

/-- All conditions form a stock. -/
theorem stock_promise : Stock V (promisePoset V).P where
  mem := (promisePoset V).P_mem
  sub := fun _ h ↦ h
  cone h t ht := (cone_le h ht).mem_left
  union h h' hle := by
    obtain ⟨h1, h2, -, h3⟩ := le_iff.mp hle
    exact mem_iff.mpr ⟨h2.1.union h1.1, (h3 _ (fun _ h ↦ h) h1.2).union h1.2⟩
  point {T F} h z₀ hz₀ hz := by
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    have hc := mem_iff.mp h
    obtain ⟨e, he, h1, h2⟩ := hc.1.count z₀ hz₀ hz
    have hF := hc.1.mem
    have hbr := definable_branch (V := V)
    let e' := ZFSet.pairSep (fun n a ↦ ZFSet.pair n a ∈ e ∧ Branch a z₀) ZFSet.omega F
    have he' : e' ∈ V := pairSep_mem (by zfdef [hbr]) hω hF
    have hm {n a} : ZFSet.pair n a ∈ e' ↔ n ∈ ZFSet.omega ∧ a ∈ F ∧ ZFSet.pair n a ∈ e ∧
        Branch a z₀ := by
      refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦ ⟨n, h1, a, h2, rfl, h3⟩⟩
      rintro ⟨n', h1, a', h2, h3, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
      exact ⟨h1, h2, h4⟩
    have hpool : Pool V (promisePoset V).P (ZFSet.prod ZFSet.omega (promisePoset V).P) :=
      ⟨(promisePoset V).P_mem, prod_mem hω (promisePoset V).P_mem, fun _ h ↦ h,
        fun T F h t ht ↦ (cone_le h ht).mem_left,
        fun n hn r hr ↦ ⟨r, ZFSet.pair_mem_prod.mpr ⟨hn, hr⟩, .refl hr⟩,
        fun n a h ↦ (ZFSet.pair_mem_prod.mp h).2⟩
    obtain ⟨T', F', z, hzV, hle, hR, hav⟩ := exists_ray hpool h he'
      (fun n hn a b ha hb ↦ h2 n hn a (hm.mp ha).2.1 b (hm.mp hb).2.1 (hm.mp ha).2.2.1
        (hm.mp hb).2.2.1) fun n a ha S _ hS ↦ hS.2 a (hm.mp ha).2.1
    obtain ⟨h3, h4, h5, h6⟩ := le_iff.mp hle
    refine ⟨T', F ∪ F', z, hzV, mem_iff.mpr ⟨h4.1.union h3.1,
      (h6 _ (fun _ h ↦ h) h3.2).union h3.2⟩, h5, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        hR.point, hR.branch, fun b hb hbz ↦ ?_⟩
    obtain ⟨n, hn, hnb⟩ := h1 b hb hbz
    exact hav n hn b (hm.mpr ⟨hn, hb, hnb, hbz⟩)

/-- The perfect trees with the empty family. -/
noncomputable def sacksStock (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ ∃ T ∈ nodeSets V, c = ZFSet.pair T ∅) (promisePoset V).P

theorem mem_sacksStock : ZFSet.pair T F ∈ sacksStock V ↔ IsSacksTree V T ∧ F = ∅ := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨h, T', _, he⟩ ↦ ?_, ?_⟩
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨(mem_iff.mp h).2.1, rfl⟩
  · rintro ⟨h, rfl⟩
    have h' : Thin V ∅ T := ⟨h, fun a ha ↦ (ZFSet.notMem_empty a ha).elim⟩
    exact ⟨mem_iff.mpr ⟨rows_empty, h'⟩, T, h'.mem_nodeSets, rfl⟩

/-- The perfect trees with the empty family form a stock. -/
theorem stock_sacks : Stock V (sacksStock V) where
  mem := by
    have h₁ := nodeSets_mem (V := V)
    exact sep_mem_of_definable (by zfdef) (promisePoset V).P_mem
  sub := fun _ h ↦ (ZFSet.mem_sep.mp h).1
  cone h t ht := by
    obtain ⟨h1, rfl⟩ := mem_sacksStock.mp h
    exact mem_sacksStock.mpr ⟨h1.subtree ht, rfl⟩
  union h h' _ := by
    obtain ⟨-, rfl⟩ := mem_sacksStock.mp h
    obtain ⟨h1, rfl⟩ := mem_sacksStock.mp h'
    exact mem_sacksStock.mpr ⟨h1, by ext; simp⟩
  point {T F} h z₀ hz₀ hz := by
    obtain ⟨-, rfl⟩ := mem_sacksStock.mp h
    obtain ⟨T', F', z, h1, -, h3, -, h4, h5, -⟩ :=
      stock_promise.point (ZFSet.mem_sep.mp h).1 z₀ hz₀ hz
    exact ⟨T, ∅, z, h1, h, fun _ h ↦ h, fun _ h ↦ h, h4, fun t ht hty ↦ h3 (h5 t ht hty),
      fun b hb ↦ (ZFSet.notMem_empty b hb).elim⟩

/-! ### Existence of fans -/

theorem Off.mono (h : Off T z n S) {n' S' : ZFSet.{u}} (hn : n' ⊆ n) (hS : S' ⊆ S) :
    Off T z n' S' := by
  obtain ⟨h1, u, hu, huz, h2, h3⟩ := h
  exact ⟨fun _ h ↦ h1 (hS h), u, hu, huz, fun v hv ↦ h2 v (hS hv),
    fun s hs hsz hd ↦ h3 s hs hsz fun _ h ↦ hn (hd h)⟩

omit [TransitiveModel V] in
/-- There are cones which leave a branch after any given length. -/
theorem exists_off (hT : IsSacksTree V T) (hz : IsPoint z) (hb : Branch T z) (m : ℕ) :
    ∃ u ∈ T, Off T z (zfNat m) (sacksSubtree T u) := by
  obtain ⟨t, ht, htz, hd⟩ := exists_node hz m
  obtain ⟨s, -, hts, h0, h1⟩ := hT.exists_split (hb t ht htz)
  have hf := isFunction_of_isFunc hz
  have key {i : ZFSet.{u}} (hi : snoc s i ∈ T) (hn : ¬snoc s i ⊆ z) :
      ∃ u ∈ T, Off T z (zfNat m) (sacksSubtree T u) :=
    ⟨_, hi, ZFSet.sep_subset, _, hi, hn, fun v hv ↦ (ZFSet.mem_sep.mp hv).2, fun s' hs' hsz hd' ↦
      fun _ h ↦ subset_snoc _ _ (hts (node_subset hf hs' hsz htz (hd ▸ hd') h))⟩
  by_cases h : snoc s ∅ ⊆ z
  · refine key h1 fun h' ↦ empty_ne_zfNat_one (hf.2 _ _ _ (h (mem_snoc.mpr (.inl rfl)))
      (h' (mem_snoc.mpr (.inl rfl))))
  · exact key h0 h

theorem dom_seq (ht : t ∈ finSeqs A) : dom t ∈ ZFSet.omega.{u} := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp ht
  exact (dom_eq_of_isFunc hf).symm ▸ hm

theorem seq_isFunction (ht : t ∈ finSeqs A) : IsFunction t := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp ht
  exact isFunction_of_isFunc hf

private theorem restrict_seq (ht : t ∈ finSeqs A) (hn : n ⊆ dom t) (hω : n ∈ ZFSet.omega.{u}) :
    restrict t n ∈ finSeqs A ∧ restrict t n ⊆ t ∧ dom (restrict t n) = n ∧
      ∀ s ⊆ t, dom s ⊆ n → s ⊆ restrict t n := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp ht
  have hd : dom t = m := dom_eq_of_isFunc hf
  have hdr : dom (restrict t n) = n := dom_restrict_of_subset hn
  have hsub : restrict t n ⊆ t := fun p hp ↦ (mem_restrict.mp hp).1
  refine ⟨mem_finSeqs.mpr ⟨n, hω, fun p hp ↦ ?_, fun a ha ↦ ?_⟩, hsub, hdr, fun s hs hds p hp ↦ ?_⟩
  · obtain ⟨hp, x, hx, y, rfl⟩ := mem_restrict.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2⟩
  · obtain ⟨b, hb, hu⟩ := hf.2 a (hd ▸ hn ha)
    exact ⟨b, mem_restrict.mpr ⟨hb, a, ha, b, rfl⟩, fun b' hb' ↦ hu b' (hsub hb')⟩
  · obtain ⟨a, b, rfl⟩ := (isFunction_of_isFunc hf).1 p (hs hp)
    exact mem_restrict.mpr ⟨hs hp, a, hds (mem_dom.mpr ⟨b, hp⟩), b, rfl⟩

/-- The condition `r` decides both names at `s` with the pair of values given by `H`. -/
private def Dec (B Y Z H r s : ZFSet.{u}) : Prop := ∃ X ∈ B, ∃ X' ∈ B,
  ZFSet.pair s (ZFSet.pair X X') ∈ H ∧ ZFSet.pair r (ZFSet.pair s X) ∈ Y ∧
    ZFSet.pair r (ZFSet.pair s X') ∈ Z

/-- The condition `(S, G)` leaves `z` after the length `n` and decides the names at the initial
segments of `t` of length less than `i`. -/
private def Good (E A B Y Z T F z H i t n S G : ZFSet.{u}) : Prop :=
  ZFSet.pair S G ∈ E ∧ F ⊆ G ∧ Off T z n S ∧
    ∀ s ∈ finSeqs A, s ⊆ t → dom s ∈ i → Dec B Y Z H (ZFSet.pair S G) s

/-- The function `H` gives values at all sequences of length less than `i`. -/
private def Inv (V : Set ZFSet.{u}) [TransitiveModel V] (E A B Y Z T F z i H : ZFSet.{u}) : Prop :=
  (∀ t ∈ finSeqs A, ∀ n ∈ ZFSet.omega.{u}, ∃ S ∈ nodeSets V, ∃ G ∈ families V,
    Good E A B Y Z T F z H i t n S G) ∧
  (∀ s ∈ finSeqs A, ∀ c ∈ ZFSet.prod B B, ∀ c' ∈ ZFSet.prod B B, ZFSet.pair s c ∈ H →
    ZFSet.pair s c' ∈ H → c = c') ∧
  ∀ s ∈ finSeqs A, ∀ c ∈ ZFSet.prod B B, ZFSet.pair s c ∈ H → dom s ∈ i

private theorem Name.value (hW : Widths V A B K W) (hY : Name V E A W j Y)
    (h : ZFSet.pair r (ZFSet.pair t X) ∈ Y) : X ∈ B := by
  obtain ⟨j', -, t', -, X', hX, he⟩ := hW.sub _ (hY.width h)
  obtain ⟨-, h⟩ := ZFSet.pair_inj.mp he
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h
  exact hX

/-- One value is taken in parts which leave the point arbitrarily late. -/
private theorem exists_value (hE : Stock V E) (hW : Widths V A B K W) (hY : Name V E A W i Y)
    (hZ : Name V E A W j Z) {l : ZFSet.{u}} (hH : Inv V E A B Y Z T F z l H)
    (ht : t ∈ finSeqs A) :
    ∃ c ∈ ZFSet.prod B B, ∀ n ∈ ZFSet.omega.{u}, ∃ S ∈ nodeSets V, ∃ G ∈ families V,
      Good E A B Y Z T F z H l t n S G ∧ ∃ X ∈ B, ∃ X' ∈ B, c = ZFSet.pair X X' ∧
        ZFSet.pair (ZFSet.pair S G) (ZFSet.pair t X) ∈ Y ∧
          ZFSet.pair (ZFSet.pair S G) (ZFSet.pair t X') ∈ Z := by
  by_contra hno
  push Not at hno
  have hno' (c : ZFSet.{u}) : ∃ m : ℕ, c ∈ ZFSet.prod B B → ∀ S ∈ nodeSets V, ∀ G ∈ families V,
      Good E A B Y Z T F z H l t (zfNat m) S G → ∀ X ∈ B, ∀ X' ∈ B, c = ZFSet.pair X X' →
        ZFSet.pair (ZFSet.pair S G) (ZFSet.pair t X) ∈ Y →
          ZFSet.pair (ZFSet.pair S G) (ZFSet.pair t X') ∉ Z := by
    by_cases hc : c ∈ ZFSet.prod B B
    · obtain ⟨n, hn, h⟩ := hno c hc
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨m, fun _ ↦ h⟩
    · exact ⟨0, fun h ↦ (hc h).elim⟩
  choose f hf using hno'
  let C := Set.image2 ZFSet.pair {X | ZFSet.pair i (ZFSet.pair t X) ∈ W}
    {X | ZFSet.pair j (ZFSet.pair t X) ∈ W}
  have hC : C.Finite := (hW.finite i t).image2 _ (hW.finite j t)
  obtain ⟨m, hm⟩ := (hC.image f).bddAbove
  obtain ⟨S, -, G, -, h1, h2, h3, h4⟩ := hH.1 t ht _ (zfNat_mem_omega m)
  obtain ⟨r₁, hr₁, hle₁, X, hX⟩ := hY.dense _ h1 t ht
  obtain ⟨r₂, hr₂, hle₂, X', hX'⟩ := hZ.dense _ hr₁ t ht
  obtain ⟨S₂, G₂, rfl⟩ := exists_pair (hE.sub _ hr₂)
  have hle := hle₂.trans hle₁
  have hE' := hE.union h1 hr₂ hle
  have hc := mem_iff.mp (hE.sub _ hE')
  have hc₂ := hE.sub _ hr₂
  have hle' : (promisePoset V).Le (ZFSet.pair S₂ (G ∪ G₂)) (ZFSet.pair S₂ G₂) :=
    le_of_subset hc₂ hc.1 hc.2 (fun _ h ↦ h) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have h5 := hY.down hX hE' (hle'.trans hle₂)
  have h6 := hZ.down hX' hE' hle'
  have hXB := hY.value hW h5
  have hXB' := hZ.value hW h6
  have hcC : ZFSet.pair X X' ∈ C := ⟨X, hY.width h5, X', hZ.width h6, rfl⟩
  refine hf _ (ZFSet.pair_mem_prod.mpr ⟨hXB, hXB'⟩) S₂ hc.2.mem_nodeSets _ hc.1.mem_families
    ⟨hE', fun _ h ↦ ZFSet.mem_union.mpr (.inl (h2 h)), h3.mono (zfNat_subset_iff.mpr
      (hm ⟨_, hcC, rfl⟩)) (le_iff.mp hle).2.2.1, fun s hs hst hd ↦ ?_⟩ X hXB X' hXB' rfl h5 h6
  obtain ⟨X₁, h7, X₂, h8, h9, h10, h11⟩ := h4 s hs hst hd
  exact ⟨X₁, h7, X₂, h8, h9, hY.down h10 hE' (hle'.trans hle), hZ.down h11 hE' (hle'.trans hle)⟩

private theorem exists_next (hE : Stock V E) (hW : Widths V A B K W) (hY : Name V E A W i Y)
    (hZ : Name V E A W j Z) (hYV : Y ∈ V) (hZV : Z ∈ V) (hT : ZFSet.pair T F ∈ E) (hz : z ∈ V)
    {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u}) (hHV : H ∈ V)
    (hHs : H ⊆ ZFSet.prod (finSeqs A) (ZFSet.prod B B)) (hH : Inv V E A B Y Z T F z l H) :
    ∃ H' ∈ V, H' ⊆ ZFSet.prod (finSeqs A) (ZFSet.prod B B) ∧ H ⊆ H' ∧
      Inv V E A B Y Z T F z (insert l l) H' := by
  have hS := finSeqs_mem_of_mem hW.base
  have hBB := prod_mem hW.values hW.values
  have hB := hW.values
  have hEV := hE.mem
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hTF := parts_mem (hE.sub _ hT)
  have hTV := trans h₁ hTF.1
  have hFV := trans h₂ hTF.2
  have hlV := trans hω hl
  obtain ⟨f, hfV, hf, hfs⟩ := exists_selector_of_definable hS hBB
    (P := fun t c ↦ ∀ n ∈ ZFSet.omega.{u}, ∃ S ∈ nodeSets V, ∃ G ∈ families V,
      Good E A B Y Z T F z H l t n S G ∧ ∃ X ∈ B, ∃ X' ∈ B, c = ZFSet.pair X X' ∧
        ZFSet.pair (ZFSet.pair S G) (ZFSet.pair t X) ∈ Y ∧
          ZFSet.pair (ZFSet.pair S G) (ZFSet.pair t X') ∈ Z)
    (by unfold Good Off Dec; zfdef) fun t ht ↦ exists_value hE hW hY hZ hH ht
  have hfn := isFunction_of_isFunc hf
  have hfm {t : ZFSet.{u}} (ht : t ∈ finSeqs A) : ZFSet.pair t (apply f t) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ ht)
  let H₁ := ZFSet.pairSep (fun t c ↦ dom t = l ∧ ZFSet.pair t c ∈ f) (finSeqs A) (ZFSet.prod B B)
  have hH₁ : H₁ ∈ V := pairSep_mem (by zfdef) hS hBB
  have hm {t c} : ZFSet.pair t c ∈ H₁ ↔ t ∈ finSeqs A ∧ dom t = l ∧ c = apply f t := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
      ⟨t, h1, c, h3 ▸ apply_mem_codomain hf h1, rfl, h2, h3 ▸ hfm h1⟩⟩
    rintro ⟨t', h1, c', -, h3, h4, h5⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    exact ⟨h1, h4, (apply_eq_of_mem hfn h5).symm⟩
  have hlo := isOrdinal_omega.isTransitive _ hl
  refine ⟨H ∪ H₁, union_mem hHV hH₁, fun w hw ↦ (ZFSet.mem_union.mp hw).elim (fun h ↦ hHs h)
    fun h ↦ ?_, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun t ht n hn ↦ ?_,
    fun s hs c hc c' hc' h h' ↦ ?_, fun s hs c hc h ↦ ?_⟩
  · obtain ⟨t, ht, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hc⟩
  · have hdt := dom_seq ht
    by_cases h : dom t ∈ l
    · obtain ⟨S, hS, G, hG, h1, h2, h3, h4⟩ := hH.1 t ht n hn
      refine ⟨S, hS, G, hG, h1, h2, h3, fun s hs hst _ ↦ ?_⟩
      have hd : dom s ∈ l := by
        obtain ⟨a, ha⟩ := mem_omega_iff.mp hdt
        obtain ⟨b, hb⟩ := mem_omega_iff.mp (dom_seq hs)
        obtain ⟨c, rfl⟩ := mem_omega_iff.mp hl
        have h5 := finSeqs_subset_dom_of_subset hst
        rw [ha] at h h5
        rw [hb] at h5 ⊢
        exact zfNat_mem_iff.mpr ((zfNat_subset_iff.mp h5).trans_lt (zfNat_mem_iff.mp h))
      obtain ⟨X, hX, X', hX', h5, h6⟩ := h4 s hs hst hd
      exact ⟨X, hX, X', hX', ZFSet.mem_union.mpr (.inl h5), h6⟩
    · have hlt : l ⊆ dom t := by
        obtain ⟨a, ha⟩ := mem_omega_iff.mp hdt
        obtain ⟨c, rfl⟩ := mem_omega_iff.mp hl
        rw [ha] at h ⊢
        exact zfNat_subset_iff.mpr (not_lt.mp fun h' ↦ h (zfNat_mem_iff.mpr h'))
      obtain ⟨hv, hvt, hdv, hmax⟩ := restrict_seq ht hlt hl
      obtain ⟨S, hS, G, hG, ⟨h1, h2, h3, h4⟩, X, hX, X', hX', h5, h6, h7⟩ := hfs _ hv n hn
      refine ⟨S, hS, G, hG, h1, h2, h3, fun s hs hst hd ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hd with hd | hd
      · obtain rfl : s = restrict t l := by
          refine ZFSet.ext fun p ↦ ⟨fun h ↦ hmax s hst (hd ▸ fun _ h ↦ h) h, fun h ↦ ?_⟩
          obtain ⟨hp, a, ha, b, rfl⟩ := mem_restrict.mp h
          obtain ⟨b', hb'⟩ := mem_dom.mp (hd ▸ ha)
          exact (seq_isFunction ht).2 _ _ _ hp (hst hb') ▸ hb'
        exact ⟨X, hX, X', hX', ZFSet.mem_union.mpr (.inr (hm.mpr ⟨hv, hdv, h5.symm⟩)), h6, h7⟩
      · obtain ⟨X, hX, X', hX', h8, h9⟩ := h4 s hs (hmax s hst (by
          obtain ⟨c, rfl⟩ := mem_omega_iff.mp hl
          obtain ⟨b, hb⟩ := mem_omega_iff.mp (dom_seq hs)
          rw [hb] at hd ⊢
          exact zfNat_subset_iff.mpr (zfNat_mem_iff.mp hd).le)) hd
        exact ⟨X, hX, X', hX', ZFSet.mem_union.mpr (.inl h8), h9⟩
  · have hirr : l ∉ l := fun h ↦ ZFSet.mem_irrefl l h
    rcases ZFSet.mem_union.mp h with h | h <;> rcases ZFSet.mem_union.mp h' with h' | h'
    · exact hH.2.1 s hs c hc c' hc' h h'
    · exact (hirr ((hm.mp h').2.1 ▸ hH.2.2 s hs c hc h)).elim
    · exact (hirr ((hm.mp h).2.1 ▸ hH.2.2 s hs c' hc' h')).elim
    · exact (hm.mp h).2.2.trans (hm.mp h').2.2.symm
  · rcases ZFSet.mem_union.mp h with h | h
    · exact ZFSet.mem_insert_iff.mpr (.inr (hH.2.2 s hs c hc h))
    · exact ZFSet.mem_insert_iff.mpr (.inl (hm.mp h).2.1)

/-- **Fans exist.** Below each condition there is a fan for two given names. Its point avoids the
promised sets which contain a given point. -/
theorem exists_fan (hE : Stock V E) (hW : Widths V A B K W) (hY : Name V E A W i Y)
    (hZ : Name V E A W j Z) (hYV : Y ∈ V) (hZV : Z ∈ V) (h₀ : ZFSet.pair T₀ F₀ ∈ E)
    (hz₀ : z₀ ∈ V) (hzp : IsPoint z₀) :
    ∃ T F z Ψ Φ, Ψ ∈ V ∧ Φ ∈ V ∧ T ⊆ T₀ ∧ F₀ ⊆ F ∧
      (∀ b ∈ F₀, Branch b z₀ → ¬Branch b z) ∧ Fan V E A Y Z T F z Ψ Φ := by
  obtain ⟨T, F, z, hz, hT, hTT, hFF, hzp', hbr, hav⟩ := hE.point h₀ z₀ hz₀ hzp
  have hc := mem_iff.mp (hE.sub _ hT)
  have hS := finSeqs_mem_of_mem hW.base
  have hBB := prod_mem hW.values hW.values
  have hB := hW.values
  have hEV := hE.mem
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hTV := trans h₁ hc.2.mem_nodeSets
  have hFV := hc.1.mem
  have hSB := prod_mem hS hBB
  have hI : Definable2 V (Inv V E A B Y Z T F z) := by
    unfold Inv Good Off Dec
    zfdef
  have h0 : Inv V E A B Y Z T F z ∅ ∅ := by
    refine ⟨fun t _ n hn ↦ ?_, fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨u, hu, h⟩ := exists_off hc.2.1 hzp' hbr m
    have hE' := hE.cone hT u hu
    have hp := parts_mem (hE.sub _ hE')
    exact ⟨_, hp.1, F, hp.2, hE', fun _ h ↦ h, h, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨f, hfV, hf, hf0, hfs⟩ := exists_sequence_of_definable (powersetIn_mem hSB)
    (a := ∅) ((mem_powersetIn hSB).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩)
    (R := fun l H H' ↦ Inv V E A B Y Z T F z l H → H ⊆ H' ∧
      Inv V E A B Y Z T F z (insert l l) H') (by zfdef [hI]) fun l hl H hH ↦ by
      obtain ⟨hHV, hHs⟩ := (mem_powersetIn hSB).mp hH
      by_cases h : Inv V E A B Y Z T F z l H
      · obtain ⟨H', h1, h2, h3, h4⟩ := exists_next hE hW hY hZ hYV hZV hT hz hl hHV hHs h
        exact ⟨H', (mem_powersetIn hSB).mpr ⟨h1, h2⟩, fun _ ↦ ⟨h3, h4⟩⟩
      · exact ⟨H, hH, fun h' ↦ (h h').elim⟩
  have hfi (m : ℕ) : Inv V E A B Y Z T F z (zfNat m) (apply f (zfNat m)) := by
    induction m with
    | zero => exact hf0.symm ▸ h0
    | succ m ih => exact (hfs _ (zfNat_mem_omega m) ih).2
  have hmono {m m' : ℕ} (h : m ≤ m') : apply f (zfNat m) ⊆ apply f (zfNat m') := by
    induction h with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun _ h ↦ (hfs _ (zfNat_mem_omega _) (hfi _)).1 (ih h)
  have hfn := isFunction_of_isFunc hf
  have hfm (m : ℕ) : ZFSet.pair (zfNat m) (apply f (zfNat m)) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega m)
  have hsub (m : ℕ) : apply f (zfNat m) ⊆ ZFSet.prod (finSeqs A) (ZFSet.prod B B) :=
    ((mem_powersetIn hSB).mp (apply_mem_codomain hf (zfNat_mem_omega m))).2
  have huni {m m' : ℕ} {s c c' : ZFSet.{u}} (h : ZFSet.pair s c ∈ apply f (zfNat m))
      (h' : ZFSet.pair s c' ∈ apply f (zfNat m')) : c = c' := by
    have h1 := hmono (le_max_left m m') h
    have h2 := hmono (le_max_right m m') h'
    obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp (hsub _ h1)
    exact (hfi _).2.1 s h3 c h4 c' (ZFSet.pair_mem_prod.mp (hsub _ h2)).2 h1 h2
  have hPS := powersetIn_mem (M := V) hSB
  let Ψ := ZFSet.pairSep (fun t X ↦ ∃ n ∈ ZFSet.omega.{u},
    ∃ H ∈ powersetIn V (ZFSet.prod (finSeqs A) (ZFSet.prod B B)), ZFSet.pair n H ∈ f ∧
      ∃ X' ∈ B, ZFSet.pair t (ZFSet.pair X X') ∈ H) (finSeqs A) B
  let Φ := ZFSet.pairSep (fun t X' ↦ ∃ n ∈ ZFSet.omega.{u},
    ∃ H ∈ powersetIn V (ZFSet.prod (finSeqs A) (ZFSet.prod B B)), ZFSet.pair n H ∈ f ∧
      ∃ X ∈ B, ZFSet.pair t (ZFSet.pair X X') ∈ H) (finSeqs A) B
  have hΨ {t X} : ZFSet.pair t X ∈ Ψ ↔ ∃ m : ℕ, ∃ X', ZFSet.pair t (ZFSet.pair X X') ∈
      apply f (zfNat m) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨m, X', h⟩ ↦ ?_⟩
    · rintro ⟨t', -, X₁, -, h1, n, hn, H, -, h3, X', -, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨m, X', (apply_eq_of_mem hfn h3).symm ▸ h4⟩
    · obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hsub _ h)
      obtain ⟨h2, h3⟩ := ZFSet.pair_mem_prod.mp h2
      exact ⟨t, h1, X, h2, rfl, _, zfNat_mem_omega m, _, apply_mem_codomain hf (zfNat_mem_omega m),
        hfm m, X', h3, h⟩
  have hΦ {t X'} : ZFSet.pair t X' ∈ Φ ↔ ∃ m : ℕ, ∃ X, ZFSet.pair t (ZFSet.pair X X') ∈
      apply f (zfNat m) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨m, X, h⟩ ↦ ?_⟩
    · rintro ⟨t', -, X₁, -, h1, n, hn, H, -, h3, X, -, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨m, X, (apply_eq_of_mem hfn h3).symm ▸ h4⟩
    · obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hsub _ h)
      obtain ⟨h2, h3⟩ := ZFSet.pair_mem_prod.mp h2
      exact ⟨t, h1, X', h3, rfl, _, zfNat_mem_omega m, _,
        apply_mem_codomain hf (zfNat_mem_omega m), hfm m, X, h2, h⟩
  refine ⟨T, F, z, Ψ, Φ, pairSep_mem (by zfdef) hS hB, pairSep_mem (by zfdef) hS hB, hTT, hFF, hav,
    hT, hz, hzp', hbr, fun h h' ↦ ?_, fun h h' ↦ ?_, fun w hw ↦ ?_, fun w hw ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨m, _, h⟩ := hΨ.mp h
    obtain ⟨m', _, h'⟩ := hΨ.mp h'
    exact (ZFSet.pair_inj.mp (huni h h')).1
  · obtain ⟨m, _, h⟩ := hΦ.mp h
    obtain ⟨m', _, h'⟩ := hΦ.mp h'
    exact (ZFSet.pair_inj.mp (huni h h')).2
  · obtain ⟨t, ht, X, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨t, ht, X, rfl⟩
  · obtain ⟨t, ht, X, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨t, ht, X, rfl⟩
  · obtain ⟨m, hm⟩ := mem_omega_iff.mp (dom_seq ht)
    obtain ⟨S, -, G, -, h1, h2, h3, h4⟩ := (hfi (m + 1)).1 t ht _ (dom_seq ht)
    refine ⟨S, G, h1, h2, h3, fun s hs hst ↦ ?_⟩
    obtain ⟨X, -, X', -, h5, h6, h7⟩ := h4 s hs hst (by
      obtain ⟨m', hm'⟩ := mem_omega_iff.mp (dom_seq hs)
      have h := finSeqs_subset_dom_of_subset hst
      rw [hm, hm'] at h
      exact hm' ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp h)))
    exact ⟨⟨X, hΨ.mpr ⟨_, X', h5⟩, h6⟩, X', hΦ.mpr ⟨_, X, h5⟩, h7⟩

end TopologyByExample.Forcing.PartitionPromise
