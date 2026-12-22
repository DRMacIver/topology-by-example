/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousCuts
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Order.RelClasses

/-!
# A compatible weak order from two-sided cuts

We work directly with the two open connected sides at each point.
Separability and homogeneity ensure that every two distinct points are
separated by a third. Connectedness then forces one of any three points
to separate the other two. Orienting the cuts produces an order whose rays
are precisely the sides.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousOrder

variable {X : Type*} [TopologicalSpace X] {p q a b c : X} {L R A B : Set X}

private structure Split (p : X) (L R : Set X) : Prop where
  lo : IsOpen L
  ro : IsOpen R
  lc : IsConnected L
  rc : IsConnected R
  disj : Disjoint L R
  cover : L ∪ R = {p}ᶜ

namespace Split

private theorem swap (h : Split p L R) : Split p R L :=
  ⟨h.ro, h.lo, h.rc, h.lc, h.disj.symm, by rw [union_comm, h.cover]⟩

private theorem sides (h : Split p L R) (ha : a ≠ p) : a ∈ L ∨ a ∈ R :=
  h.cover.symm.subset ha

private theorem ne (h : Split p L R) (ha : a ∈ L) : a ≠ p :=
  h.cover.subset (Or.inl ha)

private theorem excl (h : Split p L R) (ha : a ∈ L) : a ∉ R :=
  disjoint_left.mp h.disj ha

private theorem contains (h : Split p L R) (hA : IsPreconnected A) (hp : p ∉ A)
    (ha : a ∈ A) (hal : a ∈ L) : A ⊆ L := by
  have hs : A ⊆ L ∪ R := fun x hx ↦ h.sides (fun e ↦ hp (e ▸ hx))
  exact hA.subset_left_of_subset_union h.lo h.ro h.disj hs ⟨a, ha, hal⟩

private theorem cuts (h : Split p L R) (hA : IsPreconnected A)
    (ha : a ∈ A) (hb : b ∈ A) (hal : a ∈ L) (hbr : b ∈ R) : p ∈ A := by
  by_contra hn
  exact h.excl (h.contains hA hn ha hal hb) hbr

variable [PreconnectedSpace X]

private theorem mem_closure (h : Split p L R) : p ∈ closure L := by
  by_contra hn
  have hs : closure L ⊆ L := by
    obtain ⟨x, hx⟩ := h.lc.nonempty
    exact h.contains h.lc.isPreconnected.closure hn (subset_closure hx) hx
  have hc : IsClopen L := ⟨closure_subset_iff_isClosed.mp hs, h.lo⟩
  exact h.ne (a := p) (hc.eq_univ h.lc.nonempty ▸ mem_univ p) rfl

private theorem insert_preconnected (h : Split p L R) : IsPreconnected (insert p L) :=
  h.lc.isPreconnected.subset_closure (subset_insert _ _)
    (insert_subset h.mem_closure subset_closure)

private theorem nest (h : Split p L R) (k : Split q A B) (hp : p ∈ A) (hq : q ∈ R) :
    insert p L ⊆ A :=
  k.contains h.insert_preconnected
    (fun e ↦ Or.elim e (h.swap.ne hq) (h.swap.excl hq)) (mem_insert _ _) hp

/-- Two intersecting sides also having a point in both opposite sides are nested. -/
private theorem nested (h : Split p L R) (k : Split q A B) (ha : a ∈ L) (ha' : a ∈ A)
    (hb : b ∈ R) (hb' : b ∈ B) : L ⊆ A ∨ A ⊆ L := by
  by_cases hq : q ∈ L
  · have hp : p ∉ A := fun hp ↦ k.excl (h.swap.nest k hp hq (Or.inr hb)) hb'
    exact Or.inr (h.contains k.lc.isPreconnected hp ha' ha)
  exact Or.inl (k.contains h.lc.isPreconnected hq ha ha')

end Split

private def TwoSides (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ p : X, ∃ L R : Set X, Split p L R

private theorem TwoSides.orient (h : TwoSides X) (ha : a ≠ p) :
    ∃ L R : Set X, Split p L R ∧ a ∈ L := by
  obtain ⟨L, R, hp⟩ := h p
  rcases hp.sides ha with e | e
  · exact ⟨L, R, hp, e⟩
  · exact ⟨R, L, hp.swap, e⟩

private def Separated (a b : X) : Prop :=
  ∃ (p : X) (L R : Set X), Split p L R ∧ a ∈ L ∧ b ∈ R

private theorem Separated.pull (e : X ≃ₜ X) (h : Separated (e a) (e b)) : Separated a b := by
  obtain ⟨p, L, R, hp, ha, hb⟩ := h
  refine ⟨e.symm p, e ⁻¹' L, e ⁻¹' R, ?_, ha, hb⟩
  exact ⟨hp.lo.preimage e.continuous, hp.ro.preimage e.continuous,
    e.isConnected_preimage.mpr hp.lc, e.isConnected_preimage.mpr hp.rc, hp.disj.preimage e,
    by rw [← preimage_union, hp.cover]; ext x; exact not_congr e.toEquiv.eq_symm_apply.symm⟩

variable [PreconnectedSpace X]

/-- A triple witnessing that a cut has an inseparable partner. -/
private def Witness (a b c p : X) : Prop :=
  ∃ (q : X) (L R A B : Set X), Split p L R ∧ Split q A B ∧ ¬Separated p q ∧
    q ∈ R ∧ p ∈ A ∧ a ∈ L ∧ b ∈ R ∧ b ∈ A ∧ c ∈ B

private theorem witness_of_inseparable (ht : TwoSides X) (hpq : p ≠ q)
    (hn : ¬Separated p q) {D : Set X} (hd : Dense D) :
    ∃ abc : D × D × D, Witness abc.1.val abc.2.1.val abc.2.2.val p := by
  obtain ⟨R, L, h, hq⟩ := ht.orient hpq.symm
  obtain ⟨A, B, k, hp⟩ := ht.orient hpq
  obtain ⟨a, ha', ha⟩ := hd.inter_open_nonempty L h.ro h.rc.nonempty
  obtain ⟨c, hc', hc⟩ := hd.inter_open_nonempty B k.ro k.rc.nonempty
  have hr : (A ∩ R).Nonempty := mem_closure_iff.mp h.mem_closure A k.lo hp
  obtain ⟨b, ⟨hb'', hb'⟩, hb⟩ := hd.inter_open_nonempty _ (k.lo.inter h.lo) hr
  exact ⟨(⟨a, ha⟩, ⟨b, hb⟩, ⟨c, hc⟩), q, L, R, A, B, h.swap, k, hn, hq, hp,
    ha', hb', hb'', hc'⟩

omit [PreconnectedSpace X] in
private theorem Witness.near {x : X} {U V : Set X} (w : Witness a b c p)
    (s : Split x U V) (hb : b ∈ V) (hc : c ∈ V) (hne : p ≠ x) : p ∈ V := by
  obtain ⟨q, L, R, A, B, h, k, hn, _, _, _, _, hb', hc'⟩ := w
  have hq : q ∈ V := k.cuts s.rc.isPreconnected hb hc hb' hc'
  exact (s.sides hne).resolve_left fun hu ↦ hn ⟨x, U, V, s, hu, hq⟩

private theorem Witness.unique {x : X} (w : Witness a b c p) (w' : Witness a b c x) :
    p = x := by
  by_contra hn
  obtain ⟨q, L, R, A, B, h, k, _, hq, hp, ha, hb, _, hc⟩ := id w
  have hx : x ∈ R := w'.near h hb (k.swap.nest h.swap hq hp (Or.inr hc)) (Ne.symm hn)
  obtain ⟨y, U, V, C, D, s, t, _, hy, hu, ha', hb', _, hc'⟩ := w'
  have hp' : p ∈ V := w.near s hb' (t.swap.nest s.swap hy hu (Or.inr hc')) hn
  exact s.excl ha' (h.nest s.swap hp' hx (Or.inr ha))

private theorem separated_of_ne [SeparableSpace X] [Uncountable X] [HomogeneousSpace X]
    (ht : TwoSides X) (hpq : p ≠ q) : Separated p q := by
  by_contra hn
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : Countable D := hc.to_subtype
  have hall (x : X) : ∃ d : D × D × D, Witness d.1.val d.2.1.val d.2.2.val x := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out p x
    exact witness_of_inseparable ht (e.injective.ne hpq) (fun h ↦ hn (h.pull e)) hd
  choose f hf using hall
  apply not_countable_iff.mpr (inferInstance : Uncountable X)
  apply Function.Injective.countable (f := f)
  intro x y he
  exact (hf x).unique (he.symm ▸ hf y)

private def Divisible (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ ⦃p q : X⦄, p ≠ q → Separated p q

/-- Any two points on one side of a cut lie together beyond a further cut. -/
private theorem Split.further (h : Split p L R) (hs : Divisible X)
    (ha : a ∈ L) (hb : b ∈ L) :
    ∃ (q : X) (A B : Set X), Split q A B ∧ p ∈ A ∧ a ∈ B ∧ b ∈ B := by
  let U := {z : X | ∃ (q : X) (A B : Set X), Split q A B ∧ p ∈ A ∧ a ∈ B ∧ z ∈ B}
  have ho : IsOpen U := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro z ⟨q, A, B, k, hp, ha', hz⟩
    exact ⟨B, fun _ hw ↦ ⟨q, A, B, k, hp, ha', hw⟩, k.ro, hz⟩
  have hsub : L ⊆ U ∪ interior Uᶜ := by
    intro z hz
    by_cases hzu : z ∈ U
    · exact Or.inl hzu
    obtain ⟨q, A, B, k, hp, hz'⟩ := hs (h.ne hz).symm
    refine Or.inr (interior_maximal ?_ k.ro hz')
    rintro w hw ⟨t, C, D, m, hp', ha', hw'⟩
    rcases k.swap.nested m.swap hw hw' hp hp' with hbd | hdb
    · exact hzu ⟨t, C, D, m, hp', ha', hbd hz'⟩
    exact hzu ⟨q, A, B, k, hp, hdb ha', hz'⟩
  obtain ⟨t, A, B, k, hp, ha'⟩ := hs (h.ne ha).symm
  have hau : a ∈ U := ⟨t, A, B, k, hp, ha', ha'⟩
  by_contra hn
  obtain ⟨_, _, hz, hz'⟩ := h.lc.isPreconnected _ _ ho isOpen_interior hsub
    ⟨a, ha, hau⟩ ⟨b, hb, (hsub hb).resolve_left hn⟩
  exact interior_subset hz' hz

/-- If two of three marked points lie in one side at each point, then
every point has a side neighbourhood avoiding two marks. -/
private theorem no_fork (ht : TwoSides X) (hs : Divisible X)
    {C D : Set X} (h : Split a L R) (k : Split b A B) (m : Split c C D)
    (hb : b ∈ L) (hc : c ∈ L) (ha' : a ∈ A) (hc' : c ∈ A)
    (ha'' : a ∈ C) (hb'' : b ∈ C) : False := by
  let two (S : Set X) := (a ∈ S ∧ b ∈ S) ∨ (a ∈ S ∧ c ∈ S) ∨ (b ∈ S ∧ c ∈ S)
  have pair (p : X) : ∃ U V : Set X, Split p U V ∧ two U := by
    by_cases hpa : p = a
    · subst p
      exact ⟨L, R, h, Or.inr (Or.inr ⟨hb, hc⟩)⟩
    by_cases hpb : p = b
    · subst p
      exact ⟨A, B, k, Or.inr (Or.inl ⟨ha', hc'⟩)⟩
    by_cases hpc : p = c
    · subst p
      exact ⟨C, D, m, Or.inl ⟨ha'', hb''⟩⟩
    obtain ⟨U, V, s, hU⟩ := ht.orient (Ne.symm hpa)
    rcases s.sides (Ne.symm hpb) with eb | eb
    · exact ⟨U, V, s, Or.inl ⟨hU, eb⟩⟩
    rcases s.sides (Ne.symm hpc) with ec | ec
    · exact ⟨U, V, s, Or.inr (Or.inl ⟨hU, ec⟩)⟩
    exact ⟨V, U, s.swap, Or.inr (Or.inr ⟨eb, ec⟩)⟩
  have avoid (p : X) : ∃ (q : X) (U V : Set X), Split q U V ∧ p ∈ U ∧ two V := by
    obtain ⟨U, V, s, e⟩ := pair p
    rcases e with e | e | e
    · obtain ⟨q, W, Z, t, hp, ha, hb⟩ := s.further hs e.1 e.2
      exact ⟨q, W, Z, t, hp, Or.inl ⟨ha, hb⟩⟩
    · obtain ⟨q, W, Z, t, hp, ha, hc⟩ := s.further hs e.1 e.2
      exact ⟨q, W, Z, t, hp, Or.inr (Or.inl ⟨ha, hc⟩)⟩
    obtain ⟨q, W, Z, t, hp, hb, hc⟩ := s.further hs e.1 e.2
    exact ⟨q, W, Z, t, hp, Or.inr (Or.inr ⟨hb, hc⟩)⟩
  let E := {p : X | ∃ (q : X) (U V : Set X),
      Split q U V ∧ p ∈ U ∧ a ∈ U ∧ b ∈ V ∧ c ∈ V}
  have eo : IsOpen E := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro p ⟨q, U, V, s, hp, e⟩
    exact ⟨U, fun _ hz ↦ ⟨q, U, V, s, hz, e⟩, s.lo, hp⟩
  have ec : IsOpen Eᶜ := by
    apply isOpen_iff_forall_mem_open.mpr
    intro p hp
    obtain ⟨q, U, V, s, hp', hv⟩ := avoid p
    refine ⟨U, ?_, s.lo, hp'⟩
    rintro z hz ⟨w, F, G, t, hz', ha, hb', hc'⟩
    have he : U ⊆ F ∨ F ⊆ U := by
      rcases hv with e | e | e
      · exact s.nested t hz hz' e.2 hb'
      · exact s.nested t hz hz' e.2 hc'
      exact s.nested t hz hz' e.1 hb'
    rcases he with sub | sub
    · exact hp ⟨w, F, G, t, sub hp', ha, hb', hc'⟩
    have hna := s.excl (sub ha)
    have e := (hv.resolve_left fun e ↦ hna e.1).resolve_left fun e ↦ hna e.1
    exact hp ⟨q, U, V, s, hp', sub ha, e⟩
  obtain ⟨q, U, V, s, ha, hb', hc'⟩ := h.further hs hb hc
  have cl : IsClopen E := ⟨isOpen_compl_iff.mp ec, eo⟩
  have he := cl.eq_univ ⟨a, q, U, V, s, ha, ha, hb', hc'⟩
  have eb : b ∈ E := he.symm.subset (mem_univ b)
  obtain ⟨_, _, _, t, hb₁, _, hb₂, _⟩ := eb
  exact t.excl hb₁ hb₂

omit [PreconnectedSpace X] in
/-- Label the sides using a fixed split as reference. -/
private theorem orient (ht : TwoSides X) (h : Split p L R) (x : X) :
    ∃ U V : Set X, Split x U V ∧ (p ∈ U ↔ x ∈ R) ∧ (p ∈ V ↔ x ∈ L) ∧
      (x = p → U = L ∧ V = R) := by
  by_cases e : x = p
  · subst x
    have hl : p ∉ L := fun hp ↦ h.ne hp rfl
    have hr : p ∉ R := fun hp ↦ h.swap.ne hp rfl
    exact ⟨L, R, h, iff_of_false hl hr, iff_of_false hr hl, fun _ ↦ ⟨rfl, rfl⟩⟩
  obtain ⟨U, V, s, hp⟩ := ht.orient (Ne.symm e)
  rcases h.sides e with hx | hx
  · exact ⟨V, U, s.swap, iff_of_false (s.excl hp) (h.excl hx), iff_of_true hp hx,
      fun e' ↦ (e e').elim⟩
  exact ⟨U, V, s, iff_of_true hp hx, iff_of_false (s.excl hp) (h.swap.excl hx),
    fun e' ↦ (e e').elim⟩

private theorem no_mutual (ht : TwoSides X) (hs : Divisible X) (h : Split p L R)
    (U V : X → Set X) (s : ∀ x, Split x (U x) (V x))
    (hl : ∀ x, p ∈ U x ↔ x ∈ R) (hr : ∀ x, p ∈ V x ↔ x ∈ L) (he : U p = L)
    {x y : X} (hy : y ∈ U x) (hx : x ∈ U y) : False := by
  have first {u v : X} (hv : v ∈ U u) (hu : u ∈ U v) : p ∈ U u := by
    have hpu : p ≠ u := by
      rintro rfl
      exact h.excl (he ▸ hv) ((hl v).mp hu)
    refine ((s u).sides hpu).resolve_right fun hp ↦ ?_
    have hv' := (s u).nest h ((hr u).mp hp) hp (Or.inr hv)
    have hp' : p ∈ U v := (s u).swap.nest (s v) hu hv (Or.inr hp)
    exact (s v).excl hp' ((hr v).mpr hv')
  have hpx := first hy hx
  have hpy := first hx hy
  exact no_fork ht hs h.swap (s x) (s y) ((hl x).mp hpx) ((hl y).mp hpy)
    hpx hy hpy hx

omit [PreconnectedSpace X] in
private theorem closed_order [LinearOrder X]
    (ho : ∀ x : X, IsOpen (Iio x) ∧ IsOpen (Ioi x)) : OrderClosedTopology X := by
  refine ⟨isOpen_compl_iff.mp (isOpen_prod_iff.mpr fun x y (h : ¬x ≤ y) ↦ ?_)⟩
  obtain ⟨u, hu, v, hv, hlt⟩ := (lt_of_not_ge h).exists_disjoint_Iio_Ioi
  exact ⟨Ioi v, Iio u, (ho v).2, (ho u).1, hv, hu,
    fun ⟨a, b⟩ ⟨ha, hb⟩ ↦ not_le_of_gt (hlt b hb a ha)⟩

private theorem weak_order [Nonempty X] (ht : TwoSides X) (hs : Divisible X) :
    ∃ _ : LinearOrder X, OrderClosedTopology X ∧
      ∀ x : X, IsConnected (Iio x) ∧ IsConnected (Ioi x) := by
  classical
  obtain ⟨o⟩ := (inferInstance : Nonempty X)
  obtain ⟨L, R, h⟩ := ht o
  choose U V s hl hr he using orient ht h
  have iff' (x y : X) : x ∈ U y ↔ y ∈ V x := by
    constructor
    · intro hx
      exact ((s x).sides ((s y).ne hx).symm).resolve_left fun hy ↦
        no_mutual ht hs h U V s hl hr (he o rfl).1 hy hx
    intro hy
    exact ((s y).sides ((s x).swap.ne hy).symm).resolve_right fun hx ↦
      no_mutual ht hs h.swap V U (fun t ↦ (s t).swap) hr hl (he o rfl).2 hy hx
  let r := fun x y : X ↦ x ∈ U y
  have : IsStrictTotalOrder X r := by
    refine { toTrichotomous := Std.trichotomous_of_rel_or_eq_or_rel_swap ?_
             irrefl := fun x hx ↦ (s x).ne hx rfl
             trans := fun x y z hx hy ↦ (s y).nest (s z) hy ((iff' y z).mp hy) (Or.inr hx) }
    intro x y
    by_cases e : x = y
    · exact Or.inr (Or.inl e)
    exact ((s y).sides e).imp id fun hx ↦ Or.inr ((iff' y x).mpr hx)
  let ord := linearOrderOfSTO r
  have eq (x : X) : Ioi x = V x := Set.ext fun y ↦ iff' x y
  refine ⟨ord, closed_order ?_, fun x ↦ ⟨(s x).lc, ?_⟩⟩
  · exact fun x ↦ ⟨(s x).lo, by rw [eq]; exact (s x).ro⟩
  rw [eq]
  exact (s x).rc

/-- In an uncountable connected separable homogeneous T₁ space with a cut
point there is a linear order with closed graph whose open rays are connected. -/
theorem exists_order_of_uncountable [T1Space X] [SeparableSpace X] [Uncountable X]
    [HomogeneousSpace X] (hcut : ∃ p : X, ¬ IsPreconnected ({p}ᶜ : Set X)) :
    ∃ _ : LinearOrder X, OrderClosedTopology X ∧
      ∀ x : X, IsConnected (Iio x) ∧ IsConnected (Ioi x) := by
  have ht : TwoSides X := by
    intro p
    obtain ⟨L, R, lo, ro, lc, rc, hd, he⟩ :=
      (HomogeneousCuts.exists_exact_two_components_of_cutPoint_of_uncountable hcut).2 p
    exact ⟨L, R, ⟨lo, ro, lc, rc, hd, he⟩⟩
  exact weak_order ht (fun _ _ hpq ↦ separated_of_ne ht hpq)

/-- A nontrivial connected separable homogeneous Baire T₁ space with a cut
point admits a linear order with closed graph and connected open rays. -/
theorem exists_order [T1Space X] [SeparableSpace X] [BaireSpace X] [HomogeneousSpace X]
    [Nontrivial X] (hcut : ∃ p : X, ¬ IsPreconnected ({p}ᶜ : Set X)) :
    ∃ _ : LinearOrder X, OrderClosedTopology X ∧
      ∀ x : X, IsConnected (Iio x) ∧ IsConnected (Ioi x) := by
  have := HomogeneousCuts.uncountable_of_baire X
  exact exists_order_of_uncountable hcut

end TopologyByExample.HomogeneousOrder
