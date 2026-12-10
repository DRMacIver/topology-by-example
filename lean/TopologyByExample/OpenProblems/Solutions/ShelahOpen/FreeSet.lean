/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.Order.Zorn
public import Mathlib.Data.Set.Pairwise.Lattice

/-!
# Hajnal’s free-set argument at countable cofinality

A maximal partial coloring produces regular free sets. A common column in countably
many such sets supplies a free set at their singular limit.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function
namespace TopologyByExample.Hajnal

private theorem exists_outside {X : Type} {s : Set X} (h : #s < #X) :
    ∃ x, x ∉ s := by
  by_contra! hall
  have : s = Set.univ := Set.eq_univ_of_forall hall
  simp [this] at h

/-- A partial proper coloring of full cardinality, using any palette larger than
each point's set of forbidden neighbors. -/
theorem large_partial_coloring {X I : Type} [Nonempty I] (F : X → Set X) (κ : Cardinal)
    (hκ : ℵ₀ ≤ κ) (hI : κ < #I) (hX : κ < #X) (hF : ∀ x, #(F x) ≤ κ) :
    ∃ (D : Set X) (c : D → I), #D = #X ∧
      ∀ x y : D, x ≠ y → c x = c y → y.val ∉ F x.val := by
  classical
  let R (p q : X × I) := p.1 ≠ q.1 ∧ (p.2 = q.2 → q.1 ∉ F p.1)
  obtain ⟨s,hs⟩ := zorn_subset {s : Set (X × I) | s.Pairwise R} fun t ht hd =>
    ⟨⋃₀ t,(pairwise_sUnion hd.directedOn).2 ht,fun _ hu => subset_sUnion_of_mem hu⟩
  let D := Prod.fst '' s
  have pick (d : D) : ∃ i : I, (d.val,i) ∈ s := by
    obtain ⟨⟨a,i⟩,hs',e⟩ := d.property
    exact ⟨i, e ▸ hs'⟩
  choose c hc using pick
  have unique {x : D} {i : I} (hp : (x.val,i) ∈ s) : c x = i := by
    by_contra h
    exact (hs.1 (hc x) hp (fun he => h (congrArg Prod.snd he))).1 rfl
  refine ⟨D,c,le_antisymm (mk_set_le _) ?_,?_⟩
  · by_contra! h
    let L := ⋃ y ∈ D, F y
    have hL : #L < #X := (mk_biUnion_le F D).trans_lt
      ((mul_le_mul (le_refl (#D)) (ciSup_le' (fun y : D => hF y.val)) zero_le zero_le).trans_lt
        (mul_lt_of_lt (hκ.trans hX.le) h hX))
    obtain ⟨x,hx⟩ := exists_outside ((mk_union_le D L).trans_lt
      (add_lt_of_lt (hκ.trans hX.le) h hL))
    let c' (y : X) := if hy : y ∈ D then c ⟨y,hy⟩ else Classical.choice ‹Nonempty I›
    obtain ⟨i,hi⟩ := exists_outside (show #(c' '' F x) < #I from
        mk_image_le.trans_lt ((hF x).trans_lt hI))
    have hxD : x ∉ D := fun hh => hx (Or.inl hh)
    have good : (insert (x,i) s).Pairwise R := by
      rintro p (rfl|hp) q (rfl|hq) hne
      · exact (hne rfl).elim
      · have hqD : q.1 ∈ D := mem_image_of_mem _ hq
        refine ⟨fun he => hxD ((show x = q.1 from he) ▸ hqD),?_⟩
        intro he hy
        apply hi
        refine ⟨q.1,hy,?_⟩
        simpa [c',hqD] using (unique (x := ⟨q.1,hqD⟩) hq).trans he.symm
      · have hpD : p.1 ∈ D := mem_image_of_mem _ hp
        exact ⟨fun he => hxD ((show x = p.1 from he.symm) ▸ hpD),
            fun _ hy => hx (Or.inr (mem_iUnion₂.mpr ⟨p.1,hpD,hy⟩))⟩
      · exact hs.1 hp hq hne
    have hxs : (x,i) ∈ s := hs.2 good (subset_insert ..) (mem_insert ..)
    exact hxD (mem_image_of_mem _ hxs)
  · intro x y hne
    exact (hs.1 (hc x) (hc y) (fun he => hne (Subtype.ext (congrArg Prod.fst he)))).2

/-- A regular cardinal above the palette size can be realized as the size
of a free set even if the whole ambient space has singular cardinality. -/
theorem regular_free_subset {X I : Type} [Nonempty I] (F : X → Set X) (κ ρ : Cardinal)
    (hκ : ℵ₀ ≤ κ) (hI : κ < #I) (hρ : #I < ρ) (hr : ρ.IsRegular)
    (hX : ρ ≤ #X) (hF : ∀ x, #(F x) ≤ κ) :
    ∃ B : Set X, #B = ρ ∧ B.Pairwise (fun x y => y ∉ F x) := by
  classical
  obtain ⟨D,c,hD,hc⟩ := large_partial_coloring (I := I) F κ hκ hI (hI.trans (hρ.trans_le hX)) hF
  obtain ⟨i,hi⟩ := infinite_pigeonhole_card c ρ (hX.trans_eq hD.symm) hr.aleph0_le
    (by rwa [hr.cof_ord])
  obtain ⟨u,hu⟩ := le_mk_iff_exists_set.mp hi
  let f (a : u) : X := a.val.val.val
  have hf : Injective f := fun _ _ e => Subtype.ext (Subtype.ext (Subtype.ext e))
  refine ⟨range f,(mk_range_eq f hf).trans ?_,?_⟩
  · exact hu
  · rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩ hne
    exact hc a.val.val b.val.val (fun he => hne (congrArg Subtype.val he))
      (a.val.property.trans b.val.property.symm)

private theorem bound_small_colors {I : Type} [LinearOrder I] {s : Set I}
    (hs : #s < Order.cof I) : ∃ i : I, ∀ j ∈ s, j < i :=
  not_isCofinal_iff.mp (fun h => hs.not_ge (Order.cof_le h))

/-- Delete all earlier rows and all their outgoing neighbors, so that later
choices can only create edges pointing backwards. -/
theorem separated_rows {X : Type} (F : X → Set X) (κ : Cardinal) (hF : ∀ x, #(F x) ≤ κ)
    (r : ℕ → Cardinal) (hr : StrictMono r) (hκ : ∀ n, κ ≤ r n) (hω : ℵ₀ ≤ κ)
    (B : ℕ → Set X) (hB : ∀ n, #(B n) = r n) :
    ∃ G : ℕ → Set X, (∀ n, G n ⊆ B n) ∧ (∀ n, #(G n) = r n) ∧
      ∀ m n, m < n → ∀ x ∈ G m, ∀ y ∈ G n, y ≠ x ∧ y ∉ F x := by
  classical
  let T (i : ℕ) := B i ∪ ⋃ x ∈ B i, F x
  have hT (i : ℕ) : #(T i) ≤ r i := by
    have hbig := hω.trans (hκ i)
    calc
      _ ≤ _ := mk_union_le ..
      _ ≤ r i + (r i * r i) := add_le_add (hB i).le ((mk_biUnion_le _ _).trans
        (mul_le_mul (hB i).le (ciSup_le' fun x : B i => (hF x.val).trans (hκ i)) zero_le zero_le))
      _ = _ := by rw [mul_eq_self hbig,add_eq_self hbig]
  let H : ℕ → Set X := Nat.rec ∅ fun i s => s ∪ T i
  have hH (n : ℕ) : #(↥(H n)) < r n := by
    induction n with
    | zero => simpa [H] using (aleph0_pos.trans_le (hω.trans (hκ 0)))
    | succ n ih =>
      exact (mk_union_le (H n) (T n)).trans_lt
        (add_lt_of_lt (hω.trans (hκ _)) (ih.trans (hr (Nat.lt_succ_self n)))
          ((hT n).trans_lt (hr (Nat.lt_succ_self n))))
  have hinc : Monotone H := monotone_nat_of_le_succ fun _ => subset_union_left
  refine ⟨fun n => B n \ H n,fun _ => sdiff_subset,fun n => ?_,?_⟩
  · rw [mk_sdiff_eq_left _ ((hH n).trans_eq (hB n).symm),hB]
    exact aleph0_le_mk_set.mp ((hω.trans (hκ n)).trans_eq (hB n).symm)
  · intro m n hmn x hx y hy
    have avoid : y ∉ T m := fun he => hy.2 ((hinc hmn) (show y ∈ H (m+1) from Or.inr he))
    exact ⟨fun he => avoid (Or.inl (he ▸ hx.1)),
        fun he => avoid (Or.inr (mem_iUnion₂.mpr ⟨x,hx.1,he⟩))⟩

private structure Row (X I : Type) (B : Set X) (ρ : Cardinal.{0}) where
  cutoff : I
  point : I × ρ.out ↪ X
  mem : ∀ p, point p ∈ B
  color : X → I
  recover : ∀ p, color (point p) = p.1

private theorem next_row {X I : Type} [LinearOrder I] [Nonempty I] (F : X → Set X)
    (κ : Cardinal) (hω : ℵ₀ ≤ κ) (hcof : κ < Order.cof I) (hF : ∀ x, #(F x) ≤ κ)
    {G : ℕ → Set X} {r : ℕ → Cardinal.{0}} (n : ℕ) (hg : r n ≤ #(G n))
    (hreg : (r n).IsRegular) (hi : #I < r n)
    (old : ∀ j, j < n → Row X I (G j) (r j)) :
    ∃ a : Row X I (G n) (r n), ∀ p j (hj : j < n) y, y ∈ F (a.point p) →
      (old j hj).color y < a.cutoff := by
  classical
  let Bad (x : X) := ⋃ j : Fin n, (old j.val j.isLt).color '' F x
  have bound (x : X) : ∃ i : I, ∀ j ∈ Bad x, j < i := by
    apply bound_small_colors
    apply lt_of_le_of_lt _ hcof
    calc
      _ ≤ _ := mk_iUnion_le_sum_mk
      _ ≤ sum (fun _ : Fin n => κ) := sum_le_sum _ _ (fun _ => mk_image_le.trans (hF x))
      _ ≤ κ := by
        rw [sum_const']
        calc
          _ ≤ κ * κ := mul_le_mul (le_trans (lt_aleph0_of_finite _).le hω) le_rfl zero_le zero_le
          _ = _ := mul_eq_self hω
  choose cut hcut using bound
  obtain ⟨i,T,ht,hsize,htcut⟩ := infinite_pigeonhole_set (fun x : G n => cut x.val)
    (r n) hg hreg.aleph0_le (by rwa [hreg.cof_ord])
  have hmul : #(I × (r n).out) ≤ #T := by
    rw [mk_prod,mk_out,lift_id,lift_id]
    exact (mul_eq_right hreg.aleph0_le hi.le (mk_ne_zero I)).le.trans hsize
  obtain ⟨e⟩ := (le_def _ _).mp hmul
  let f := e.trans (Function.Embedding.subtype (· ∈ T))
  have : Nonempty (r n).out := nonempty_out (aleph0_pos.trans_le hreg.aleph0_le).ne'
  let c (x : X) := (invFun f x).1
  let a : Row X I (G n) (r n) := ⟨i,f,fun p => ht (e p).property,c,
    fun p => congrArg Prod.fst (leftInverse_invFun f.injective p)⟩
  refine ⟨a,?_⟩
  intro p j hj y hy
  have hb : (old j hj).color y ∈ Bad (a.point p) :=
    mem_iUnion.mpr ⟨⟨j,hj⟩,mem_image_of_mem _ hy⟩
  exact (hcut _ _ hb).trans_eq (htcut (e p).property)

/-- Choose the same column in all rows, above their countably many cutoffs. -/
theorem free_of_regular_rows {X I : Type} [LinearOrder I] [Nonempty I] (F : X → Set X)
    (κ : Cardinal) (hω : ℵ₀ ≤ κ) (hcof : κ < Order.cof I) (hF : ∀ x, #(F x) ≤ κ)
    (G : ℕ → Set X) (r : ℕ → Cardinal.{0}) (hg : ∀ n, r n ≤ #(G n))
    (hreg : ∀ n, (r n).IsRegular) (hi : ∀ n, #I < r n)
    (hsep : ∀ m n, m < n → ∀ x ∈ G m, ∀ y ∈ G n, y ≠ x ∧ y ∉ F x)
    (hfree : ∀ n, (G n).Pairwise (fun x y => y ∉ F x)) :
    ∃ D : Set X, (∀ n, r n ≤ #D) ∧ D.Pairwise (fun x y => y ∉ F x) := by
  classical
  let R (n : ℕ) := Row X I (G n) (r n)
  have next (n : ℕ) (old : ∀ j, j < n → R j) := next_row F κ hω hcof hF n (hg n)
    (hreg n) (hi n) old
  let A (n : ℕ) : R n := Nat.lt_wfRel.wf.fix (C := R) (fun n prev => (next n prev).choose) n
  have rule (n : ℕ) : A n = (next n (fun j _ => A j)).choose :=
    WellFounded.fix_eq ..
  have step (n : ℕ) (p) (j : ℕ) (hj : j < n) (y : X) (hy : y ∈ F ((A n).point p)) :
      (A j).color y < (A n).cutoff := by
    have hh := (next n (fun j _ => A j)).choose_spec
    rw [← rule n] at hh
    exact hh p j hj y hy
  obtain ⟨i,hcut⟩ := bound_small_colors (I := I) (s := range (fun n => (A n).cutoff))
    (mk_range_le.trans_lt (by simpa using hω.trans_lt hcof))
  let pts (n : ℕ) (p : (r n).out) := (A n).point (i,p)
  have hp (n p) : pts n p ∈ G n := (A n).mem _
  have back (m n : ℕ) (hmn : m < n) (p : (r m).out) (q : (r n).out) :
      pts m p ∉ F (pts n q) := by
    intro he
    have hl := step n (i,q) m hmn (pts m p) he
    rw [show (A m).color (pts m p) = i from (A m).recover _] at hl
    exact hl.not_gt (hcut _ (mem_range_self n))
  refine ⟨⋃ n,range (pts n),?_,?_⟩
  · intro n
    have inj : Injective (pts n) := fun _ _ h => congrArg Prod.snd ((A n).point.injective h)
    calc
      r n = #(range (pts n)) := by rw [mk_range_eq _ inj,mk_out]
      _ ≤ _ := mk_le_mk_of_subset (subset_iUnion (fun k => range (pts k)) n)
  · intro x hx y hy hne
    obtain ⟨m,p,rfl⟩ := mem_iUnion.mp hx
    obtain ⟨n,q,rfl⟩ := mem_iUnion.mp hy
    rcases lt_trichotomy m n with h|rfl|h
    · exact (hsep m n h _ (hp ..) _ (hp ..)).2
    · exact hfree _ (hp ..) (hp ..) hne
    · exact back n m h q p

/-- Hajnal's free-set theorem in the countable-cofinality case of Juhász's
discrete-set argument. Each point forbids at most κ neighbors. -/
theorem countable_cofinal_free_set (X : Type) (F : X → Set X) (κ : Cardinal.{0})
    (hω : ℵ₀ ≤ κ) (hF : ∀ x, #(F x) ≤ κ) (r : ℕ → Cardinal.{0}) (hr : StrictMono r)
    (reg : ∀ n, (r n).IsRegular) (bounds : ∀ n, κ < r n ∧ r n < #X)
    (sup_eq : (⨆ n, r n) = #X) :
    ∃ D : Set X, #D = #X ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  classical
  let I := (Order.succ κ).ord.ToType
  have hI : #I = Order.succ κ := by simp [I]
  have hκI : κ < #I := (Order.lt_succ κ).trans_eq hI.symm
  have : Nonempty I := (mk_ne_zero_iff).mp (aleph0_pos.trans (hω.trans_lt hκI)).ne'
  have hcof : κ < Order.cof I := by
    change κ < Order.cof (Order.succ κ).ord.ToType
    rw [Ordinal.cof_toType,(isRegular_succ hω).cof_ord]
    exact Order.lt_succ _
  let s n := r (n+1)
  have hs (n) : #I < s n := hI.trans_lt
      ((Order.succ_le_of_lt (bounds n).1).trans_lt (hr (Nat.lt_succ_self n)))
  choose B hB hfree using fun n => regular_free_subset (I := I) F κ (s n) hω hκI (hs n)
    (reg (n+1)) (bounds (n+1)).2.le hF
  obtain ⟨G,hGB,hG,hsep⟩ := separated_rows F κ hF s (fun _ _ hij => hr (Nat.succ_lt_succ hij))
    (fun n => (bounds (n+1)).1.le) hω B hB
  obtain ⟨D,hD,hd⟩ := free_of_regular_rows (I := I) F κ hω hcof hF G s (fun n => (hG n).ge)
    (fun n => reg (n+1)) hs hsep (fun n => (hfree n).mono (hGB n))
  refine ⟨D,le_antisymm (mk_set_le _) ?_,fun _ hx _ hy => hd hx hy⟩
  rw [← sup_eq]
  exact ciSup_le' fun n => (hr (Nat.lt_succ_self n)).le.trans (hD n)

end TopologyByExample.Hajnal
