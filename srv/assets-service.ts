import cds from '@sap/cds';

export default cds.service.impl(function () {
	this.before('CREATE', 'Assets', (req) => {
		if (!req.data.date) {
			req.data.date = req.timestamp.toISOString().slice(0, 10);
		}
	});
});
