const LABELS = new Map([
  ['paid', 'Pagado'],
  ['pending', 'Pendiente'],
  ['refunded', 'Reembolsado'],
  ['partially_refunded', 'Reembolso parcial'],
  ['failed', 'Fallido'],
  ['canceled', 'Cancelado'],
  ['cancelled', 'Cancelado'],
]);

export function orderStatusLabel(status: string): string {
  return LABELS.get(status) ?? 'Estado desconocido';
}
